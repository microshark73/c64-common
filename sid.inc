.filenamespace SID
/*
 Returns the SID version in the accumulator
 Use the return value as:
 bmi SID8580
 bpl SID6581
 */
alma: 
		dec $d020
		rts
		
.macro DetectVersion() {
start:	sei
		lda #11
		sta $d011
		
		lda #$20
		sta $d40e
		sta $d40f
		
		lda #%00110001
		sta $d412
		
		ldx #0
		stx high

loop:	lda $d41b
		cmp high
		bcc ahead
		sta high
ahead:	dex
		bne loop
		
		lda #%00110000
		sta $d412
		
		cli
		lda #27
		sta $d011
		lda high
		rts
high:	.byte 0
}