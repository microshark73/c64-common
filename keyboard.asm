#importonce

// PETSCII codes of the keys that have no printable character, as KERNAL.GETIN
// returns them. For the others use the character: cmp #'Y' (with a PETSCII
// .encoding), with SHIFT: cmp #KEY.SHIFT + 'Y'
KEY: {
	.label SHIFT        = $80 // add it to the code of a letter
	.label STOP         = $03 // RUN/STOP
	.label RETURN       = $0d
	.label SHIFT_RETURN = $8d
	.label SPACE        = $20
	.label DEL          = $14
	.label INST         = $94
	.label HOME         = $13
	.label CLR          = $93
	.label CRSR_DOWN    = $11
	.label CRSR_UP      = $91
	.label CRSR_RIGHT   = $1d
	.label CRSR_LEFT    = $9d
	.label F1           = $85
	.label F2           = $89
	.label F3           = $86
	.label F4           = $8a
	.label F5           = $87
	.label F6           = $8b
	.label F7           = $88
	.label F8           = $8c
	.label LEFT_ARROW   = $5f // the key left of 1
	.label UP_ARROW     = $5e
	.label POUND        = $5c
	.label SHIFT_POUND  = $a9
	.label SHIFT_PLUS   = $db
	.label SHIFT_MINUS  = $dd
}
