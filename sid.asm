#import "constants.asm"

#importonce

.filenamespace SidTools
/*
 Returns the SID version in the accumulator
 Use the return value as:
 bmi SID8580
 bpl SID6581
 */
.macro DetectVersion() {
start:
	sei
	lda #11
	sta VIC.VERTICAL_CONTROL

	lda #$20
	sta SID.VOICE_3_FREQ_LO
	sta SID.VOICE_3_FREQ_HI

	lda #%00110001
	sta SID.VOICE_3_CONTROL

	ldx #0
	stx high

!loop:
	lda SID.OSCILLATOR_3
	cmp high
	bcc ahead
	sta high
ahead:
	dex
	bne !loop-

	lda #%00110000
	sta SID.VOICE_3_CONTROL

	cli
	lda #27
	sta VIC.VERTICAL_CONTROL
	lda high
	rts
high: .byte 0
}