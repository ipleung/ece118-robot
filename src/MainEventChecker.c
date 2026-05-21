#include "MainEventChecker.h"

/*
 * Stub event checker. The framework requires at least one event-
 * checking function to be registered. We don't use them, so this
 * always returns 0 (no event detected).
 */
uint8_t TemplateCheckBattery(void)
{
    return 0;
}