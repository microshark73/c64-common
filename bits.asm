#importonce

/*
 Bit rotation of a byte, done while assembling. The bits that fall out come back
 on the other side (unlike ror / rol, there is no carry in between).
 b: byte ($00-$ff), n: number of bits, 0 or more
 */
.function RotateRight(b, n) {
	.var shift = mod(n, 8)
	.return ((b >> shift) | (b << (8 - shift))) & $ff
}

.function RotateLeft(b, n) {
	.var shift = mod(n, 8)
	.return ((b << shift) | (b >> (8 - shift))) & $ff
}
