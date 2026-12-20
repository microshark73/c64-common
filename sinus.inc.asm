#importonce
.filenamespace SinusGenerator

.function @SineTab(length, min, max) {
	.return SineTab(length, min, max, 0)
}

.function @SineTab(length, min, max, offset){
	.print "[INF] Generating sine curve at $" + toHexString(*, 4) + " between " + min + " and " + max + " (Amplitude:" + [max - min] + ")"

	.var list = List(length)

	.for(var i = 0; i < length; i++) {
		.var value = min+[[1.0 + [sin(toRadians(i*360/length))]]/2.0] * [max-min]
		.eval list.set(mod(i + offset, length), round(value))
	}
	.return list
}

.function @CosineTab(length, min, max){
	.return CosineTab(length, min, max, 0)
}

.function @CosineTab(length, min, max, offset){
	.print "[INF] Generating cosine curve at $" + toHexString(*, 4) + " between " + min + " and " + max + " (Amplitude:" + [max - min] + ")"

	.var list = List(length)

	.for(var i = 0; i < length; i++) {
		.var value = min+[[1.0 + [cos(toRadians(i*360/length))]]/2.0] * [max-min]
		.eval list.set(mod(i + offset, length), round(value))
	}
	.return list
}

.function @GenerateSine(length, min, max){
	.return GenerateSine(length, min, max, 0);
}

.function @GenerateSine(length, min, max, offset){
	.print "[INF] Generating sine curve with " + length +  " elements between " + min + " and " + max + " (Amplitude: " + [max - min + 1] + ", offset: " + offset +")"

	.var list = List(length)

	.for(var i = 0; i < length; i++) {
		.var value = min+[[1 + [sin(toRadians(i*360/length))]]/2.0] * [max-min]
		.eval list.set(mod(i + offset, length), round(value))
	}
	.return list
}
