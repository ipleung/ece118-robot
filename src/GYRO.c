/*
<<<<<<< Updated upstream
 * IO debug harness for the Uno32 I/O protection board.
 *
 * UART commands (115200):
 *   o - set all I/O pins to OUTPUT (PWM on hardware PWM pins)
 *   i - set all I/O pins to INPUT and sample levels
 *   r - refresh the pin diagram without changing mode
 *   ? - help
=======
 * IO debug harness for the ECE118 Uno32 I/O protection board.
 *
 * Selected port pin levels are shown on the three LED banks:
 *   Bank 1 (red):    pins 3-6
 *   Bank 2 (yellow): pins 7-10  (pins 9-10 only on X/Y/Z)
 *   Bank 3 (green):  pins 11-12 on X/Y/Z, or mirrors pins 3-6 on V/W
 *
 * UART (115200):
 *   v/w/x/y/z - select port to display
 *   i         - all pins INPUT  (PWM off)
 *   o         - all pins OUTPUT (PWM on Z06 Y12 Y10 Y04 X11)
 *   ?         - help
>>>>>>> Stashed changes
 */

#include <xc.h>
#include <stdio.h>
#include <stdint.h>

#include "BOARD.h"
#include "IO_Ports.h"
<<<<<<< Updated upstream
=======
#include "LED.h"
>>>>>>> Stashed changes
#include "pwm.h"
#include "serial.h"

#define PORTVW_ALL_PINS  0x01F8u
#define PORTXYZ_ALL_PINS 0x1FF8u
#define PORTZ_IO_PINS    (PORTXYZ_ALL_PINS & ~(PIN10 | PIN12))

#define ALL_PWM_PINS (PWM_PORTZ06 | PWM_PORTY12 | PWM_PORTY10 | PWM_PORTY04 | PWM_PORTX11)

<<<<<<< Updated upstream
#define PWM_TEST_DUTY 500u
#define INPUT_REFRESH_TICKS 20000000u

=======
#define LED_PORTX_PINS (PIN3 | PIN4 | PIN5 | PIN6 | PIN7 | PIN8 | PIN9 | PIN10 | PIN12)
#define LED_PORTY_PINS (PIN3 | PIN4 | PIN5)

#define PWM_TEST_DUTY 500u
#define LED_REFRESH_TICKS 500000u

>>>>>>> Stashed changes
typedef enum {
    IO_MODE_INPUT = 0,
    IO_MODE_OUTPUT
} IoMode_t;

<<<<<<< Updated upstream
static IoMode_t g_mode = IO_MODE_OUTPUT;
static uint8_t g_pwmActive = FALSE;

=======
static IoMode_t g_mode = IO_MODE_INPUT;
static int8_t g_displayPort = PORTW;
static uint8_t g_pwmActive = FALSE;

static const char PORT_LABELS[] = {'V', 'W', 'X', 'Y', 'Z'};

>>>>>>> Stashed changes
static uint16_t PortMask(int8_t port)
{
    if (port <= PORTW) {
        return PORTVW_ALL_PINS;
    }
    if (port == PORTZ) {
        return PORTZ_IO_PINS;
    }
    return PORTXYZ_ALL_PINS;
}

<<<<<<< Updated upstream
static uint8_t PinIsPwm(int8_t port, uint8_t pin)
{
    if (port == PORTZ && pin == 6) {
        return TRUE;
    }
    if (port == PORTY && (pin == 4 || pin == 10 || pin == 12)) {
        return TRUE;
    }
    if (port == PORTX && pin == 11) {
        return TRUE;
    }
    return FALSE;
}

static uint8_t PinIsUart(int8_t port, uint8_t pin)
{
    return (port == PORTZ) && (pin == 10 || pin == 12);
}

static uint8_t PinIsGroundedHeader(int8_t port, uint8_t pin)
{
    (void)port;
    return (pin <= 2) || (pin >= 13);
}

static uint8_t PinIsNotConnected(int8_t port, uint8_t pin)
{
    return (port <= PORTW) && (pin >= 9);
}

static uint8_t PinIsInput(int8_t port, uint8_t pin)
{
    switch (port) {
    case PORTV:
        switch (pin) {
        case 3: return PORTV03_TRIS;
        case 4: return PORTV04_TRIS;
        case 5: return PORTV05_TRIS;
        case 6: return PORTV06_TRIS;
        case 7: return PORTV07_TRIS;
        case 8: return PORTV08_TRIS;
        default: return TRUE;
        }
    case PORTW:
        switch (pin) {
        case 3: return PORTW03_TRIS;
        case 4: return PORTW04_TRIS;
        case 5: return PORTW05_TRIS;
        case 6: return PORTW06_TRIS;
        case 7: return PORTW07_TRIS;
        case 8: return PORTW08_TRIS;
        default: return TRUE;
        }
    case PORTX:
        switch (pin) {
        case 3: return PORTX03_TRIS;
        case 4: return PORTX04_TRIS;
        case 5: return PORTX05_TRIS;
        case 6: return PORTX06_TRIS;
        case 7: return PORTX07_TRIS;
        case 8: return PORTX08_TRIS;
        case 9: return PORTX09_TRIS;
        case 10: return PORTX10_TRIS;
        case 11: return PORTX11_TRIS;
        case 12: return PORTX12_TRIS;
        default: return TRUE;
        }
    case PORTY:
        switch (pin) {
        case 3: return PORTY03_TRIS;
        case 4: return PORTY04_TRIS;
        case 5: return PORTY05_TRIS;
        case 6: return PORTY06_TRIS;
        case 7: return PORTY07_TRIS;
        case 8: return PORTY08_TRIS;
        case 9: return PORTY09_TRIS;
        case 10: return PORTY10_TRIS;
        case 11: return PORTY11_TRIS;
        case 12: return PORTY12_TRIS;
        default: return TRUE;
        }
    case PORTZ:
        switch (pin) {
        case 3: return PORTZ03_TRIS;
        case 4: return PORTZ04_TRIS;
        case 5: return PORTZ05_TRIS;
        case 6: return PORTZ06_TRIS;
        case 7: return PORTZ07_TRIS;
        case 8: return PORTZ08_TRIS;
        case 9: return PORTZ09_TRIS;
        case 10: return PORTZ10_TRIS;
        case 11: return PORTZ11_TRIS;
        case 12: return PORTZ12_TRIS;
        default: return TRUE;
        }
    default:
        return TRUE;
    }
}

static uint8_t PinIsHigh(int8_t port, uint8_t pin)
{
    uint16_t mask = (uint16_t)(1u << pin);
    return (IO_PortsReadPort(port) & mask) != 0;
}

static unsigned int PwmChannelForPin(int8_t port, uint8_t pin)
{
    if (port == PORTZ && pin == 6) {
        return PWM_PORTZ06;
    }
    if (port == PORTY && pin == 12) {
        return PWM_PORTY12;
    }
    if (port == PORTY && pin == 10) {
        return PWM_PORTY10;
    }
    if (port == PORTY && pin == 4) {
        return PWM_PORTY04;
    }
    if (port == PORTX && pin == 11) {
        return PWM_PORTX11;
    }
    return 0;
=======
static uint8_t PortIsSixPin(int8_t port)
{
    return port <= PORTW;
}

static void RestoreLedPinDirections(void)
{
    IO_PortsSetPortOutputs(PORTX, LED_PORTX_PINS);
    IO_PortsSetPortOutputs(PORTY, LED_PORTY_PINS);
>>>>>>> Stashed changes
}

static void PwmStop(void)
{
    if (!g_pwmActive) {
        return;
    }
    PWM_RemovePins(ALL_PWM_PINS);
    PWM_End();
    g_pwmActive = FALSE;
}

static void PwmStart(void)
{
    if (g_pwmActive) {
        return;
    }
    if (PWM_Init() != SUCCESS) {
        printf("ERROR: PWM_Init failed\r\n");
        return;
    }
    PWM_SetFrequency(PWM_DEFAULT_FREQUENCY);
    if (PWM_AddPins(ALL_PWM_PINS) != SUCCESS) {
        printf("ERROR: PWM_AddPins failed\r\n");
        return;
    }
    PWM_SetDutyCycle(PWM_PORTZ06, PWM_TEST_DUTY);
    PWM_SetDutyCycle(PWM_PORTY12, PWM_TEST_DUTY + 50u);
    PWM_SetDutyCycle(PWM_PORTY10, PWM_TEST_DUTY + 100u);
    PWM_SetDutyCycle(PWM_PORTY04, PWM_TEST_DUTY + 150u);
    PWM_SetDutyCycle(PWM_PORTX11, PWM_TEST_DUTY + 200u);
    g_pwmActive = TRUE;
}

static void SetAllPortsInput(void)
{
    PwmStop();
    IO_PortsSetPortInputs(PORTV, PORTVW_ALL_PINS);
    IO_PortsSetPortInputs(PORTW, PORTVW_ALL_PINS);
    IO_PortsSetPortInputs(PORTX, PORTXYZ_ALL_PINS);
    IO_PortsSetPortInputs(PORTY, PORTXYZ_ALL_PINS);
    IO_PortsSetPortInputs(PORTZ, PORTZ_IO_PINS);
<<<<<<< Updated upstream
=======
    RestoreLedPinDirections();
>>>>>>> Stashed changes
    g_mode = IO_MODE_INPUT;
}

static void SetAllPortsOutput(void)
{
    IO_PortsSetPortOutputs(PORTV, PORTVW_ALL_PINS);
    IO_PortsSetPortOutputs(PORTW, PORTVW_ALL_PINS);
    IO_PortsSetPortOutputs(PORTX, PORTXYZ_ALL_PINS);
    IO_PortsSetPortOutputs(PORTY, PORTXYZ_ALL_PINS);
    IO_PortsSetPortOutputs(PORTZ, PORTZ_IO_PINS);
    IO_PortsWritePort(PORTV, 0);
    IO_PortsWritePort(PORTW, 0);
    IO_PortsWritePort(PORTX, 0);
    IO_PortsWritePort(PORTY, 0);
    IO_PortsWritePort(PORTZ, 0);
<<<<<<< Updated upstream
=======
    RestoreLedPinDirections();
>>>>>>> Stashed changes
    PwmStart();
    g_mode = IO_MODE_OUTPUT;
}

<<<<<<< Updated upstream
static void PrintPinCell(int8_t port, uint8_t pin)
{
    if (PinIsGroundedHeader(port, pin)) {
        printf(" G ");
        return;
    }
    if (PinIsNotConnected(port, pin)) {
        printf(" - ");
        return;
    }
    if (PinIsUart(port, pin)) {
        printf(" U ");
        return;
    }

    if (g_mode == IO_MODE_OUTPUT && g_pwmActive && PinIsPwm(port, pin)) {
        unsigned int duty = PWM_GetDutyCycle((unsigned char)PwmChannelForPin(port, pin));
        printf("%3u", duty);
        return;
    }

    if (PinIsInput(port, pin)) {
        printf(PinIsHigh(port, pin) ? " H " : " L ");
        return;
    }

    printf(PinIsHigh(port, pin) ? " H " : " L ");
}

static void PrintPortRow(int8_t port, char portLabel)
{
    uint8_t pin;
    uint16_t value = IO_PortsReadPort(port);

    printf("PORT %c |", portLabel);
    for (pin = 1; pin <= 14; pin++) {
        PrintPinCell(port, pin);
        if (pin != 14) {
            printf("|");
        }
    }
    printf("|  raw=0x%04X\r\n", value);
}

static void PrintPinDiagram(void)
{
    static const char portLabels[] = {'V', 'W', 'X', 'Y', 'Z'};
    int8_t port;

    printf("\r\n");
    printf("============================================================\r\n");
    printf(" IO BOARD STATUS  mode=%s\r\n",
           g_mode == IO_MODE_INPUT ? "INPUT" : "OUTPUT");
    printf(" Legend: G=GND  -=N/C  U=UART  H=high  L=low  ###=PWM duty\r\n");
    printf(" PWM pins: Z06 Y12 Y10 Y04 X11  (freq=%u Hz)\r\n",
           g_pwmActive ? PWM_GetFrequency() : 0u);
    printf(" Header:  1   2   3   4   5   6   7   8   9  10  11  12  13  14\r\n");
    printf("------------------------------------------------------------\r\n");

    for (port = PORTV; port <= PORTZ; port++) {
        PrintPortRow(port, portLabels[port]);
    }

    printf("------------------------------------------------------------\r\n");
    printf(" Pin detail:\r\n");
    for (port = PORTV; port <= PORTZ; port++) {
        uint8_t pin;
        uint8_t first = TRUE;
        uint16_t mask = PortMask(port);

        for (pin = 3; pin <= 12; pin++) {
            uint16_t bit = (uint16_t)(1u << pin);
            if ((mask & bit) == 0) {
                continue;
            }
            if (first) {
                printf("  %c:", portLabels[port]);
                first = FALSE;
            }
            if (PinIsInput(port, pin)) {
                printf(" %02u:IN-%c", pin, PinIsHigh(port, pin) ? 'H' : 'L');
            } else if (g_pwmActive && PinIsPwm(port, pin)) {
                printf(" %02u:PWM-%u", pin,
                       PWM_GetDutyCycle((unsigned char)PwmChannelForPin(port, pin)));
            } else {
                printf(" %02u:OUT-%c", pin, PinIsHigh(port, pin) ? 'H' : 'L');
            }
        }
        if (!first) {
            printf("\r\n");
        }
    }
    printf("============================================================\r\n");
=======
static unsigned char PatternForPins(uint16_t value, uint16_t pinMask, uint8_t firstPin)
{
    unsigned char pattern = 0;
    uint8_t bit;

    for (bit = 0; bit < 4; bit++) {
        uint16_t pinBit = (uint16_t)(1u << (firstPin + bit));
        if ((pinMask & pinBit) && (value & pinBit)) {
            pattern |= (unsigned char)(1u << bit);
        }
    }
    return pattern;
}

static void DisplayPortOnLeds(int8_t port)
{
    uint16_t value = (uint16_t)IO_PortsReadPort(port);
    uint16_t mask = PortMask(port);
    unsigned char bank1;
    unsigned char bank2;
    unsigned char bank3;

    bank1 = PatternForPins(value, mask, 3);
    bank2 = PatternForPins(value, mask, 7);
    bank3 = PatternForPins(value, mask, 11);

    if (PortIsSixPin(port)) {
        bank3 = bank1;
    }

    LED_SetBank(LED_BANK1, bank1);
    LED_SetBank(LED_BANK2, bank2);
    LED_SetBank(LED_BANK3, bank3);
>>>>>>> Stashed changes
}

static void PrintHelp(void)
{
<<<<<<< Updated upstream
    printf("\r\nCommands:\r\n");
    printf("  o  all pins OUTPUT (PWM active on Z06 Y12 Y10 Y04 X11)\r\n");
    printf("  i  all pins INPUT  (PWM stopped, levels sampled)\r\n");
    printf("  r  refresh diagram\r\n");
    printf("  ?  this help\r\n");
=======
    printf("\r\nIO LED display harness\r\n");
    printf("  v/w/x/y/z  select port shown on LED banks\r\n");
    printf("  i          all pins INPUT\r\n");
    printf("  o          all pins OUTPUT + PWM on motor pins\r\n");
    printf("  ?          help\r\n");
    printf("LED map: B1=pin3-6  B2=pin7-10  B3=pin11-12 (B3 mirrors B1 on V/W)\r\n");
    printf("ON = pin HIGH\r\n");
}

static void SelectPort(int8_t port)
{
    g_displayPort = port;
    printf("\r\nDisplaying PORT %c on LED banks\r\n", PORT_LABELS[port]);
    DisplayPortOnLeds(g_displayPort);
>>>>>>> Stashed changes
}

static void HandleCommand(char cmd)
{
    switch (cmd) {
<<<<<<< Updated upstream
    case 'o':
    case 'O':
        SetAllPortsOutput();
        printf("\r\nSwitched to OUTPUT mode.\r\n");
        PrintPinDiagram();
=======
    case 'v':
    case 'V':
        SelectPort(PORTV);
        break;
    case 'w':
    case 'W':
        SelectPort(PORTW);
        break;
    case 'x':
    case 'X':
        SelectPort(PORTX);
        break;
    case 'y':
    case 'Y':
        SelectPort(PORTY);
        break;
    case 'z':
    case 'Z':
        SelectPort(PORTZ);
>>>>>>> Stashed changes
        break;
    case 'i':
    case 'I':
        SetAllPortsInput();
<<<<<<< Updated upstream
        printf("\r\nSwitched to INPUT mode.\r\n");
        PrintPinDiagram();
        break;
    case 'r':
    case 'R':
        PrintPinDiagram();
=======
        printf("\r\nINPUT mode - LEDs show live pin levels\r\n");
        DisplayPortOnLeds(g_displayPort);
        break;
    case 'o':
    case 'O':
        SetAllPortsOutput();
        printf("\r\nOUTPUT mode - PWM active on Z06 Y12 Y10 Y04 X11\r\n");
        DisplayPortOnLeds(g_displayPort);
>>>>>>> Stashed changes
        break;
    case '?':
        PrintHelp();
        break;
    default:
<<<<<<< Updated upstream
        printf("\r\nUnknown command '%c' (try ?)\r\n", cmd);
=======
>>>>>>> Stashed changes
        break;
    }
}

int main(void)
{
    uint32_t lastRefresh = 0;

    BOARD_Init();

<<<<<<< Updated upstream
    printf("\r\n\r\n=== IO Board Debug Harness ===\r\n");
    PrintHelp();

    SetAllPortsOutput();
    PrintPinDiagram();
=======
    printf("\r\n\r\n=== IO Board LED Debug Harness ===\r\n");
    PrintHelp();

    if (LED_Init() != SUCCESS) {
        printf("FATAL: LED_Init failed\r\n");
        while (1);
    }
    if (LED_AddBanks(LED_BANK1 | LED_BANK2 | LED_BANK3) != SUCCESS) {
        printf("FATAL: LED_AddBanks failed\r\n");
        while (1);
    }

    SetAllPortsInput();
    SelectPort(PORTW);
>>>>>>> Stashed changes
    lastRefresh = _CP0_GET_COUNT();

    while (1) {
        if (!IsReceiveEmpty()) {
            HandleCommand(GetChar());
            lastRefresh = _CP0_GET_COUNT();
        }

<<<<<<< Updated upstream
        if (g_mode == IO_MODE_INPUT &&
            (_CP0_GET_COUNT() - lastRefresh) >= INPUT_REFRESH_TICKS) {
            PrintPinDiagram();
=======
        if ((_CP0_GET_COUNT() - lastRefresh) >= LED_REFRESH_TICKS) {
            DisplayPortOnLeds(g_displayPort);
>>>>>>> Stashed changes
            lastRefresh = _CP0_GET_COUNT();
        }
    }

    return 0;
}
