accessing
channel

	^ (self status bitAnd: 16r0F) + 1