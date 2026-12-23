#import "constants.asm"

#importonce
.filenamespace raster

#import "macros.asm" // AssertSamePage
#import "pseudocommands.asm" // :wait

/*
 Stable raster in a raster IRQ, with a second IRQ on the next line (double IRQ).
 Needs the KERNAL switched off (the IRQ vector is at $fffe). Call it at the start of the
 IRQ handler, after saving the registers. Destroys a and x.
 */
.macro @StabilizeIrq() {
// @see http://codebase64.net/doku.php?id=base:stable_raster_routine

	// Raster Stabilizing Code

	// A Raster Compare IRQ is triggered on cycle 0 on the current $d012 line
	// The MPU needs to finish it's current OP code before starting the Interrupt Handler,
	// meaning a 0 -> 7 cycles delay depending on OP code.
	// Then a 7 cycle delay is spendt invoking the Interrupt Handler (Push SR/PC to stack++)
	// Then 13 cycles for storing registers (pha, txa, pha, tya, pha)

	// CYCLECOUNT: [20 -> 27] cycles after Raster IRQ occurred.

	// Set up Wedge IRQ vector
	lda #<wedgeIrq
	sta KERNAL.IRQ_ADDRESS
	lda #>wedgeIrq
	sta KERNAL.IRQ_ADDRESS + 1

	// Set the Raster IRQ to trigger on the next Raster line
	inc VIC.RASTER_COUNTER

	// Acknowlege current Raster IRQ
	lda #$01
	sta VIC.INTERRUPT_STATUS

	// Store current Stack Pointer (will be messed up when the next IRQ occurs)
	tsx

	// Allow IRQ to happen (Remeber the Interupt flag is set by the Interrupt Handler).
	cli

	// Execute NOPs untill the raster line changes and the Raster IRQ triggers
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	nop
	// Add one extra nop for 65 cycle NTSC machines

	// CYCLECOUNT: [64 -> 71]

wedgeIrq:
	// At this point the next Raster Compare IRQ has triggered and the jitter is max 1 cycle.
	// CYCLECOUNT: [7 -> 8] (7 cycles for the interrupt handler + [0 -> 1] cycle Jitter for the NOP)

	// Restore previous Stack Pointer (ignore the last Stack Manipulation by the IRQ)
	txs

	// PAL-63  // NTSC-64    // NTSC-65
	//---------//------------//-----------
	ldx #$08 // ldx #$08   // ldx #$09
	dex // dex        // dex
	bne *-1 // bne *-1    // bne *-1
	bit $00 // nop
				// nop

	// Check if $d012 is incremented and rectify with an aditional cycle if neccessary
	lda VIC.RASTER_COUNTER
	cmp VIC.RASTER_COUNTER // <- critical instruction (ZERO-Flag will indicate if Jitter = 0 or 1)

	// CYCLECOUNT: [61 -> 62] <- Will not work if this timing is wrong

	// cmp $d012 is originally a 5 cycle instruction but due to piplining tech. the
	// 5th cycle responsible for calculating the result is executed simultaniously
	// with the next OP fetch cycle (first cycle of beq *+2).

	// Add one cycle if $d012 wasn't incremented (Jitter / ZERO-Flag = 0)
	beq *+2

	// Stable code
}

/*
 Stable raster without an IRQ, for code that polls $d012: a light pen latch gives the
 cycle within the line, and that selects the entry into a NOP slide.

 Before the first use (once, in the init code):
	lda #$ff
	sta CIA1.DATA_DIR_B // port B is output, bit 4 is the light pen line
 and interrupts must be off (sei, no NMI), or they must not hit this code.

 Usage: poll $d012, then a :wait, then this macro. It takes out a jitter of up to 16
 cycles, but only if all of it falls into one 16 cycle window of the line (the X
 position is used modulo 128 pixels): set this with the :wait before the macro.

 - Works once per frame: the VIC latches the light pen only once in a frame.
 - Fire in joystick port 1 or a pressed key can hold the light pen line low.
 - Leaves $ff in $dc01. Destroys a, keeps x and y.
 */
.macro @StabilizeLightPen() {
	lda #$00
	sta CIA1.DATA_PORT_B
	dec CIA1.DATA_PORT_B // $00 -> $ff edge latches the light pen
	lda VIC.LIGHT_PEN_X
	lsr
	lsr
	lsr
	bcc !+ // +1 cycle if bit 2 was 0
!:
	and #$07
	sta slideEntry
	bpl slideEntry: slide // always taken, entry 0-7
slide:
	.fill 7, NOP
	:AssertSamePage(slide, slide + 7, "The slide of StabilizeLightPen")
}
