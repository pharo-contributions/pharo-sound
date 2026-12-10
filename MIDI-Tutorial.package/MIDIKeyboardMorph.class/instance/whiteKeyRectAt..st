geometry
whiteKeyRectAt: anIndex

	| width |
	width := self whiteKeyWidth.
	^ (Rectangle origin: self left + (anIndex * width) @ self top extent: width @ self height) rounded