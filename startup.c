/* startup.c - boilerplate that runs before main().
 * You rarely need to edit this file. */

#include <stdint.h>

/* Symbols created by linker.ld */
extern uint32_t _estack;
extern uint32_t _sidata, _sdata, _edata, _sbss, _ebss;

int  main(void);
void Reset_Handler(void);
void Default_Handler(void);

/* The vector table: a list of addresses at the start of Flash.
 * On reset the CPU loads entry 0 into the stack pointer and
 * jumps to the address in entry 1. The rest are exception handlers;
 * we point them all at Default_Handler (an endless loop) for now. */
__attribute__((section(".isr_vector"), used))
const uint32_t vector_table[16] = {
    (uint32_t)&_estack,          /* 0: initial stack pointer */
    (uint32_t)Reset_Handler,     /* 1: Reset                 */
    (uint32_t)Default_Handler,   /* 2: NMI                   */
    (uint32_t)Default_Handler,   /* 3: HardFault             */
    (uint32_t)Default_Handler,   /* 4: MemManage             */
    (uint32_t)Default_Handler,   /* 5: BusFault              */
    (uint32_t)Default_Handler,   /* 6: UsageFault            */
    0, 0, 0, 0,                  /* 7-10: reserved           */
    (uint32_t)Default_Handler,   /* 11: SVCall               */
    (uint32_t)Default_Handler,   /* 12: Debug monitor        */
    0,                           /* 13: reserved             */
    (uint32_t)Default_Handler,   /* 14: PendSV               */
    (uint32_t)Default_Handler,   /* 15: SysTick              */
};

/* First code that runs after power-up or reset */
void Reset_Handler(void)
{
    /* Copy initialised globals from Flash to RAM */
    uint32_t *src = &_sidata;
    uint32_t *dst = &_sdata;
    while (dst < &_edata) {
        *dst++ = *src++;
    }

    /* Zero the uninitialised globals */
    dst = &_sbss;
    while (dst < &_ebss) {
        *dst++ = 0;
    }

    main();

    while (1) { }   /* main should never return */
}

void Default_Handler(void)
{
    while (1) { }
}
