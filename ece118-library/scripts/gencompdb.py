#!/usr/bin/env python

# Fix out of order typing annotations for python < 3.14
from __future__ import annotations

import os
import sys
from os import path

import platform

import json
import xml.etree.ElementTree as ElementTree
import argparse

import logging

import typing


# Global version string only used for log messages
GENCOMPDB_VERSION = "1.2.2"

class GlobalDirectories(object):
    """
    Class containing all installation directory candidates used to simplify the process of locating
    MPLab X, XC32, and DFP files on user PC.
    Attempts to locate all files automatically based on platform defaults,
    and supports adding additional search directories.
    """

    class VersionedDirectory(object):
        """
        Finding versions of each installed pack/mplab/xc32 is a common task,
        so encapsulate searching for installed versions in wrapper class with version and path to the installation.
        """

        def __init__(self, version: SemanticVersion, dir: str):
            self.version = version
            self.dir = dir

        @staticmethod
        def search(dir: str) -> typing.Iterable[GlobalDirectories.VersionedDirectory]:
            """
            Search the top-level directory for directory entries that have names parseable as a version string,
            and produce user-visible warnings when an entry cannot be parsed as a version.
            """

            for directory in filter(os.DirEntry.is_dir, os.scandir(dir)):
                version = SemanticVersion.parse(directory.name)
                if version is not None:
                    yield GlobalDirectories.VersionedDirectory(version, directory.path)
                else:
                    logging.warning(f"Failed to parse version '{directory.name}' in {dir}")

        def __str__(self) -> str: return f"({self.version})[{self.dir}]"
        def __repr__(self) -> str: return self.__str__()
        def __hash__(self) -> int: return self.version.__hash__()
        def __lt__(self, other: GlobalDirectories.VersionedDirectory): return self.version.__lt__(other.version)
        def __eq__(self, other: object) -> bool:
            return isinstance(other, GlobalDirectories.VersionedDirectory) and self.version.__eq__(other.version)
    
    def __init__(
        self,
        mplab_cands: set[str],
        microchip_cands: set[str],
        xc32_cands: set[str],
        pack_cands: set[str]
    ):
        """
        Attempt to locate all installations of MPLab X, the XC32 compiler, and collect any Microchip pack installation candidate locations.
        """

        MICROCHIP_INSTALL_DIR_DEFAULT: str = \
            "C:/Program Files/Microchip/" if platform.system() == "Windows" else \
            "/Applications/microchip/" if platform.system() == "Darwin" else "/opt/microchip/"

        microchip_cands.add(MICROCHIP_INSTALL_DIR_DEFAULT)

        PACKS_CANDIDATES_DEFAULT: set[str] = set([
            path.expanduser("~/.mchp_packs/")
        ])

        pack_cands = pack_cands.union(PACKS_CANDIDATES_DEFAULT)

        mplab_cands.update((path.join(microchip_dir, "mplabx") for microchip_dir in microchip_cands))
        xc32_cands.update((path.join(microchip_dir, "xc32") for microchip_dir in microchip_cands))

        def locate_all_versions(candidates: typing.Iterable[str]) -> set[GlobalDirectories.VersionedDirectory]:
            """
            Iterate through the list of `candidates` search paths and find all child version directories,
            then collect them into a set and warn on duplicate versions being located.
            """
            
            installations = (
                versioned_dir for search_dir in filter(
                    GlobalDirectories.path_exists_warn(lambda d: f"candidate install directory {d} does not exist"),
                    candidates
                )
                for versioned_dir in GlobalDirectories.VersionedDirectory.search(search_dir)
            )
            
            existing_versions: set[GlobalDirectories.VersionedDirectory] = set()
            for v in installations:
                if v in existing_versions:
                    existing_location = next(filter(v.__eq__, existing_versions))
                    if existing_location.dir != v.dir:
                        logging.warning(
                            f"Found duplicate version {v.version} in {v.dir} and {existing_location.dir}, using {existing_location.dir}"
                        )
                else:
                    existing_versions.add(v)
            return existing_versions
             

        self.xc32 = locate_all_versions(xc32_cands) 
        self.mplab = locate_all_versions(mplab_cands) 

        pack_cands.update((path.join(mplab.dir, "packs") for mplab in self.mplab))

        self.packs = set(filter(GlobalDirectories.path_exists_warn(lambda dir: f"Pack candidate directory {dir} does not exist"), pack_cands))

        logging.info(f"microchip packs dirs {self.packs}")
        logging.info(f"xc32 installations {self.xc32}")
        logging.info(f"mplab installations {self.mplab}")
    
    @staticmethod
    def path_exists_warn(warning: typing.Callable[[str], str]) -> typing.Callable[[str], bool]:
        """Return the same as `path.exists` but also produce a user-facing warning using the given function if the path does not exist"""
        
        def produce_warning(check_path: str) -> bool:
            if not path.exists(check_path):
                logging.warning(warning(check_path))
                return False
            else: return True

        return produce_warning

    def locate_pack(self, pack: MPLabXProjectConfig.Toolchain.Pack) -> GlobalDirectories.VersionedDirectory | None:
        """
        Locate the given Microchip device package by searching through each candidate and attempting to locate
        the most suitable version.
        """

        suitable_locations = filter(
            path.exists,
            (path.join(packs_dir, pack.vendor, pack.name) for packs_dir in self.packs)
        )

        pack_versions = (
            installed_version for dir in suitable_locations
            for installed_version in GlobalDirectories.VersionedDirectory.search(dir)
        )

        return min(pack_versions, key=lambda cand: pack.version.diff(cand.version), default=None)

    def locate_xc32(self, version: SemanticVersion) -> GlobalDirectories.VersionedDirectory | None:
        """
        Locate the XC32 compiler installation that most closely matches the desired version.
        """
          
        return min(self.xc32, key=lambda cand: version.diff(cand.version), default=None)

class MPLabXProjectConfig(object):
    """
    Configuration data parsed from MPLAB X project files.
    """

    # Expected version number for MPLab X project descriptor XML.
    # Provides at least warnings for version mismatches in the absence of true versioned parsing
    CONFIG_DESCRIPTOR_VERSION = "65"
    
    class Toolchain(object):
        """
        Toolchain configuration as parsed from the project root XML file.
        Abstracts away compiler-specific option names and schema to get the common include directories and gcc-compatible compiler flags.
        """

        class Pack(object):
            """
            Simple structure with name, vendor and version as parsed from the `packs` array of XML document
            """

            def __init__(self, name: str, vendor: str, version: SemanticVersion):
                self.name = name
                self.vendor = vendor
                self.version = version

            @staticmethod
            def parse(node: XmlNode) -> MPLabXProjectConfig.Toolchain.Pack | None:
                """Read the pack descriptor from the given xml node, failing if the version cannot be parsed"""

                name = node.attrib['name']
                vendor = node.attrib['vendor']
                version = SemanticVersion.parse(node.attrib['version'])
                return None if version is None else MPLabXProjectConfig.Toolchain.Pack(name, vendor, version)

        def __init__(self, project_root_path: str, root: XmlNode):
            """
            Parse an XML `conf` node to get toolset data and parse custom language toolchain config if supported (currently only supports xc32/c32 config)
            """

            self.name = root.attrib['name']

            toolset = root.require("./toolsSet")

            self.device = toolset.requiretext("./targetDevice").strip()
            self.language_toolchain = toolset.requiretext("./languageToolchain")
            language_toolchain_version_str = toolset.requiretext("./languageToolchainVersion")
            language_toolchain_version = SemanticVersion.parse(language_toolchain_version_str)
            if language_toolchain_version is None:
                raise ValueError(f"Failed to parse '{self.language_toolchain} language toolchain version {language_toolchain_version_str}")
            
            self.language_toolchain_version = language_toolchain_version

            self.packs: list[MPLabXProjectConfig.Toolchain.Pack] = []
            for node in root.findall("./packs/pack"):
                pack = MPLabXProjectConfig.Toolchain.Pack.parse(node)
                if pack is None:
                    logging.warning(f"Failed to deserialize included package {node}")
                    continue
                self.packs.append(pack)

            self.include_dirs: set[str] = set()

            if self.language_toolchain == "XC32" or self.language_toolchain == "C32":
                def get_includes(xml_xpath: str) -> typing.Iterable[str]:
                    """
                    Get all include directories from a semicolon-separated list in the given path from the root XML node.
                    Also handles removing invalid entries from the include paths and malformed elements with no `value` attrib.
                    """

                    node = root.find(xml_xpath)
                    if node is None: return ()

                    include_str: str | None = node.attrib['value']
                    if include_str is None: return ()

                    return filter(
                        GlobalDirectories.path_exists_warn(lambda inc: f"toolchain '{self.name}' specifies nonexistent include directory {inc}"),
                        (
                            include_dir if path.isabs(include_dir) else path.normpath(path.join(project_root_path, include_dir))
                            for include_dir in include_str.split(';') if include_dir != ""
                        )
                    )
                 
                self.include_dirs.update(get_includes("./C32/property[@key='extra-include-directories']"))
                self.include_dirs.update(get_includes("./C32CPP/property[@key='extra-include-directories']"))
                self.include_dirs.update(get_includes("./C32Global/property[@key='common-include-directories']"))
        

    def __init__(self, project_root_path: str):
        """
        Parse all MPLab X configuration files in the given `root` directory.
        If `canonicalize` is True, attempt to get absolute paths to the project root and all includes,
        otherwise only normalize include paths relative to the project root
        """
         
        project_root_path = path.abspath(project_root_path)
        self.root_path = project_root_path

        public_configuration_path = path.join(project_root_path, "nbproject/configurations.xml") 
        config_desc = XmlNode(ElementTree.parse(os.open(public_configuration_path, os.O_RDONLY)).getroot())
        
        config_desc_version = config_desc.attrib["version"]
        if config_desc_version != MPLabXProjectConfig.CONFIG_DESCRIPTOR_VERSION:
            logging.warning(f'configuration descriptor root has version {config_desc_version}, expecting {MPLabXProjectConfig.CONFIG_DESCRIPTOR_VERSION}')

        folder_xpath = lambda name: f"./logicalFolder[@name='{name}'][@projectFiles='true']"
        root_folder = config_desc.require(folder_xpath("root"))
        headers_folder = root_folder.require(folder_xpath("HeaderFiles"))
        sources_folder = root_folder.require(folder_xpath("SourceFiles"))

        def get_canon_logical_folder_entries(project_root: str, folder: XmlNode) -> typing.Iterable[str]:
            """
            Get all top-level and nested `itemPath` entries in the given `folder` logical folder parsed from the configuration descriptor.
            Fixes all relative file paths by prepending the project root path and normalizing.
            """
            
            # Get all top-level entries of the logical folder root and keep absolute paths,
            # or prepend the project root if the path is relative
            yield from (
                file if path.isabs(file) else path.normpath(path.join(project_root, file))
                for file in (element.text.strip() for element in folder.findall("./itemPath"))
            )

            for nested in folder.findall("./logicalFolder"):
                yield from get_canon_logical_folder_entries(project_root, nested)
        
        self.headers = set(get_canon_logical_folder_entries(project_root_path, headers_folder))
        self.sources = set(get_canon_logical_folder_entries(project_root_path, sources_folder))

        self.confs: list[MPLabXProjectConfig.Toolchain] = []
        for cfg_root in config_desc.findall("./confs/conf"):
            try:
                self.confs.append(MPLabXProjectConfig.Toolchain(project_root_path, cfg_root))
            except Exception as e:
                logging.warning(f"Failed to parse toolchain config '{cfg_root.attrib['name'] or '<NO NAME>'}: {e}'")

def gen_compile_commands(
    proj: MPLabXProjectConfig,
    tool: MPLabXProjectConfig.Toolchain,
    paths: GlobalDirectories,
    compiler_name: str,
) -> list[dict]:
    """
    Generate compile_commands json object for the given project using the given toolchain configuration.
    """
    
    # Generate GCC include argument for the given path
    def gccinc(inc: str) -> str: return f"-I{inc}"

    DEFAULT_COMPILE_ARGS = [
        "-D__LANGUAGE_C__",
        "-D__STDC_HOSTED__=0",
        "-nostdinc",
        "-nostdinc++",
        "-nobuiltininc"
    ]

    logging.debug(f"gen compile commands for {proj.root_path} conf '{tool.name}'-{tool.language_toolchain}({tool.language_toolchain_version}) with target {tool.device}")

    compile_args = [
        compiler_name,
        *DEFAULT_COMPILE_ARGS
    ]
    
    if tool.device.startswith("PIC"):
        compile_args.append(f"-D__{tool.device.removeprefix('PIC')}__")
    else:
        logging.warning(f"Unknown target device {tool.device} - target defines will not be added")

    compile_args.extend(
        gccinc(dir) for dir in tool.include_dirs
    )

    for pack in tool.packs:
        installed_pack = paths.locate_pack(pack)
        if installed_pack is None:
            logging.warning(f"Failed to locate project-included package {pack.name}-v{pack.version}")
            continue

        if installed_pack.version != pack.version:
            logging.warning(f"Cannot find version '{pack.version}' of '{pack.name}', using '{installed_pack.version}'")

        pack_include_path = path.join(installed_pack.dir, "include")
        if not path.exists:
            logging.warning(f"Pack '{pack.name}' has no 'include' directory")
            continue

        logging.debug(f"found include directory {pack_include_path} for {pack.name}")

        compile_args.append(gccinc(pack_include_path))
    
    if tool.language_toolchain in ["XC32", "C32"]:
        installed_xc32 = paths.locate_xc32(tool.language_toolchain_version)
        if installed_xc32 is None:
            logging.fatal(f"Failed to locate compiler version {tool.language_toolchain_version}")
            exit(-1)

        if installed_xc32.version != tool.language_toolchain_version:
            logging.warning(f"Local xc32 '{installed_xc32.version}' does not match project-specified '{tool.language_toolchain_version}'")

        if installed_xc32.version.major in [4,5]:
            pic32mx_dirname = "pic32m" if installed_xc32.version.major == 5 else "pic32mx"

            builtin_includes = [
                path.join(installed_xc32.dir, pic32mx_dirname, "include", "pic32m-libs"),
                path.join(installed_xc32.dir, pic32mx_dirname, "include", "musl"),
            ]
            
            libgcc_versions_dir = path.join(installed_xc32.dir, "lib", "gcc", pic32mx_dirname)
            libgcc = max(GlobalDirectories.VersionedDirectory.search(libgcc_versions_dir), default=None)

            if libgcc is not None:
                logging.debug(f"found libgcc {libgcc}")
                builtin_includes.append(path.join(libgcc.dir, "include"))
            else:
                logging.warning(f"Failed to locate any standard library versions for xc32 {installed_xc32.version} in {libgcc_versions_dir}")
            
            compile_args.extend((
                gccinc(builtin) for builtin in filter(
                    GlobalDirectories.path_exists_warn(lambda dir: f"Builtin include directory '{dir}' does not exist"),
                    builtin_includes
                )
            ))
        else:
            logging.warning(f"Unsupported compiler version {installed_xc32.version} - no builtin include directories")
    else:
        logging.warning(f"Unknown toolchain {tool.language_toolchain} ({tool.language_toolchain_version})")

    return [
        {
            'file': path.basename(source_path),
            'arguments': compile_args,
            'directory': path.dirname(source_path),
            'output': f"{path.basename(source_path)}.o"
        } for source_path in proj.sources
    ]

def main():
    parser = argparse.ArgumentParser(
        description =
            """
            Parse MPLab X IDE project files to generate a compile_commands.json database for use with LSP servers.\n
            """,
        epilog=f"gencompdb {GENCOMPDB_VERSION} <bkliebmann@gmail.com>",
    )
    
    parser.add_argument(
        "-p,--projectpath",
        dest="projectpath",
        help="Relative or absolute path to the MPLab project directory (will usually end with '.X')",
    )
    
    parser.add_argument(
        "-m,--mplab-path",
        metavar="PATH",
        dest="mplab_paths",
        action="append",
        default=[],
        nargs="*",
        help="Additional search paths for MPLab X installation directory (not including version string)"
    )

    parser.add_argument(
        "-M,--microchip-path",
        metavar="PATH",
        dest="microchip_paths",
        action="append",
        default=[],
        nargs="*",
        help="Additional search paths for Microchip general installation directory"
    )

    parser.add_argument(
        "-x,--xc32-path",
        metavar="PATH",
        dest="xc32_paths",
        default=[],
        action='append',
        nargs="*",
        help="Additional search paths for XC32 installation directory (not including version string)"
    )

    parser.add_argument(
        "-d,--dfp-path",
        metavar="PATH",
        dest="dfp_paths",
        nargs="*",
        default=[],
        action='append',
        help="Additional search paths for MPLAB installed packages"
    )

    parser.add_argument(
        "-t,--toolchain-config",
        metavar="NAME",
        dest="toolchain_config_name",
        default="default",
        help="Name of the toolchain configuration to use from the MPLab project"
    )

    parser.add_argument(
        "-o,--output",
        metavar="PATH",
        dest="output",
        default="./compile_commands.json",
        help="Path to output compile commands file ('-o' - gives stdout)"
    )

    parser.add_argument(
        "--debug",
        dest="debug",
        action="store_true",
        help="Enable additional debug logging"
    )

    parser.add_argument(
        "--no-color",
        dest="no_color",
        action="store_true",
        help="Disable ansi color codes for logging"
    )

    parser.add_argument(
        "--generated-compiler-name",
        dest="generated_compiler_name",
        default="gcc",
        help="Set a custom compiler name to precede the generated compile commands-- for very picky language servers"
    )

    args = parser.parse_args()

    logging.getLogger().addHandler(ConsoleLogHandler(not args.no_color, logging.DEBUG))
    if args.debug:
        logging.getLogger().setLevel(logging.DEBUG)

    # Use provided project directory and try to find a ".X" directory in the CWD, otherwise use the CWD
    projectpath = args.projectpath or next((entry.path for entry in os.scandir("./") if entry.name.endswith(".X")), "./")
    
    # Argparse provides terrible list-of-lists as default input type, flatten it and make it a set
    argset = lambda arg: set(i for j in arg for i in j)

    paths = GlobalDirectories(argset(args.mplab_paths), argset(args.microchip_paths), argset(args.xc32_paths), argset(args.dfp_paths))
    
    try:
        project = MPLabXProjectConfig(projectpath)
    except Exception as e:
        logging.fatal(f"Failed to read MPLab X project configuration from '{projectpath}': {e}")
        exit(-1)

    conf = next(filter(lambda conf: conf.name == args.toolchain_config_name, project.confs), None)

    if conf is None:
        available_toolchains = [tools.name for tools in project.confs]
        logging.fatal(
            f"Failed to locate project toolchain configuration '{args.toolchain_config_name}' - available are {available_toolchains}"
        )
        exit(-1)

    compile_commands = gen_compile_commands(project, conf, paths, args.generated_compiler_name)

    output = sys.stdout if args.output == "-" else open(args.output, "w")
    json.dump(compile_commands, output, indent=2)

class SemanticVersion(object):
    """
    Semantic version tuple with (major, minor, patch) numbers with methods to parse strings into semantic versions,
    and implements a total ordering over tuples.
    Also stores the original version string that it was parsed from to find directories with the same name.
    """

    def __init__(self, s: str, major: int, minor: int, patch: int):
        self.original = s
        self.tuple = (major, minor, patch)
    
    @staticmethod
    def parse(s: str) -> SemanticVersion | None:
        """
        Parse a semantic version tuple from the given string,
        which may be prefixed by a 'v' character.
        Also adds a minor and patch version if they are not present (e.g. 'v6.20' => (6,20,0))
        """
        try:
            nums = (int(v) for v in s.strip().removeprefix('v').split('.'))
            return SemanticVersion(s, next(nums), next(nums, 0), next(nums, 0))
        except Exception as e:
            logging.debug(f"Failed to parse semantic version string {s}: {e}")
            return None 

    @property
    def major(self) -> int: return self.tuple[0]
    @property
    def minor(self) -> int: return self.tuple[1]
    @property
    def patch(self) -> int: return self.tuple[2]

    def diff(self, other: SemanticVersion) -> tuple[int, int, int]:
        """Return absolute-valued difference between two versions for use with basic closest-version matching"""

        return typing.cast(
            tuple[int,int,int],
            tuple((abs(s_v - o_v) for (s_v,o_v) in zip(self.tuple, other.tuple))),
        )


    def __lt__(self, other: SemanticVersion) -> bool: return self.tuple.__lt__(other.tuple)
    def __eq__(self, other: object) -> bool:
        return isinstance(other, SemanticVersion) and self.tuple == other.tuple
    def __hash__(self) -> int: return self.tuple.__hash__()
    def __str__(self) -> str: return self.original
    def __repr__(self) -> str: return f"'{str(self)}'"

class XmlNode(object):
    """
    Wrapper over an `ElementTree.Element` with methods to explicitly require elements that throw
    more descriptive exceptions on failure.
    """

    def __init__(self, element: ElementTree.Element[str]):
        self.element = element

    def require(self, path: str) -> XmlNode:
        """Require that the given xpath expression produces an XML node"""

        child = self.find(path)
        if child is None:
            raise ValueError(f"Failed to find node {path} in {self.element.tag}")
        return child

    def requiretext(self, path: str) -> str:
        """Require that the given xpath expression produces an XML node and get the text content from it"""
        return self.require(path).element.text or ''

    def find(self, path: str) -> XmlNode | None:
        """Attempt to find the first XML node that matches the given xpath expression"""
        child = self.element.find(path)
        return XmlNode(child) if child is not None else None

    def findall(self, path: str) -> typing.Iterable[XmlNode]:
        """Find all XML nodes that match the given xpath expression"""
        return (XmlNode(v) for v in self.element.findall(path))

    def __getattr__(self, name: str): return getattr(self.element, name)

class ConsoleLogHandler(logging.Handler):
    """
    Dead simple console log handler that prints ANSI escape codes if enabled.
    """

    def __init__(self, ansi: bool, level: logging._Level = 0):
        super().__init__(level)
        self.ansi = ansi

    def emit(self, record: logging.LogRecord):
        TAG_COLOR: dict[logging._Level, str] = {
            logging.DEBUG: "0;32",
            logging.INFO: "0;32",
            logging.WARNING: "1;33",
            logging.ERROR: "1;31",
            logging.FATAL: "1;31",
        }

        MESSAGE_COLOR: dict[logging._Level, str] = {
            logging.DEBUG: "2",
            logging.INFO: "2",
            logging.WARNING: "0",
            logging.ERROR: "1",
            logging.FATAL: "1"
        }

        ANSICODE = lambda code: f"\x1b[{code}m"
        
        if self.ansi:
            print(f"{ANSICODE(TAG_COLOR[record.levelno])}[{record.levelname}]{ANSICODE(0)} {ANSICODE(MESSAGE_COLOR[record.levelno])}{record.getMessage()}{ANSICODE(0)}")
        else:
            print(f"[{record.levelname}] {record.getMessage()}")


if __name__ == "__main__":
    main()
