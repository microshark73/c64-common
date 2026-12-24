#importonce

/*
 Sequences: a script that is called once per frame and goes on where it stopped.
 It resumes through the operand of a jmp at its start; the macros below store the
 address in it and end the call with rts. Every script has its own pt, so more
 scripts can run side by side.

	mainSequence: {			// jsr mainSequence in every frame
		jmp pt: again
	again:
		PtWaitTicks(pt, 5 * 50)
		PtCall(pt, fadeIn)
		jmp again
	}

 Call the macros at the top level of the script only, not from a subroutine of it.
 The code between two of them runs in a single frame.
 */

/*
 Waits ticks frames (1-65535), then goes on with the code after the macro.
 25 bytes, 35 from 256 ticks up. Destroys a.
 */
.macro PtWaitTicks(pt, ticks) {
	.errorif ticks < 1 || ticks > 65535, "Ticks must be 1-65535"

	.if (ticks < 256) {
		lda #0
		sta count
		lda #<again
		sta pt
		lda #>again
		sta pt + 1
	again:
		lda count: #0
		cmp #ticks
		beq done
		inc count
		rts
	done:
	} else {
		lda #<(ticks + 1)
		sta countLo
		lda #>ticks // not ticks + 1: a low byte of 0 already counts 256
		sta countHi
		lda #<again
		sta pt
		lda #>again
		sta pt + 1
	again:
		lda countLo: #<(ticks + 1)
		dec countLo
		bne skipHi
		lda countHi: #>ticks
		beq done
		dec countHi
	skipHi:
		rts
	done:
	}
}

/*
 Calls callback in every frame until it returns a non-zero value in a, then goes
 on with the code after the macro in the same frame.
 */
.macro PtCall(pt, callback) {
	lda #<address
	sta pt
	lda #>address
	sta pt + 1
address:
	jsr callback
	cmp #0
	bne done
	rts
done:
}
