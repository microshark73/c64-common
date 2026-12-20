.pseudocommand wait cycles {
	.var value = cycles.getValue()
	.var type = cycles.getType()
	
	.if (value < 2) .error "Baj van babam :) Minimum 2 orajelet tudunk csak varni!"
	.if (type != AT_IMMEDIATE) .error "Baj van babam :) Csak IMMEDIATE ertek johet, pl #$10"
	.if (mod(value, 2) == 1) {
		bit $EA
		.fill floor(value / 2) - 1, NOP
	} else {
		.fill round(value / 2), NOP
	}
}
.assert ":wait #$02", {:wait #$02}, {nop}
.assert ":wait #$03", {:wait #$03}, {bit $ea}
.assert ":wait #$04", {:wait #$04}, {nop; nop}
.assert ":wait #$05", {:wait #$05}, {bit $EA; nop}
