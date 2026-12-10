geometry
blackKeyRectAt: anIndex
	"The black key to the right of white key anIndex"

	| width |
	width := self whiteKeyWidth.
	^ (Rectangle origin: self left + (anIndex + 1 * width) - (width * 0.3) @ self top extent: width * 0.6 @ (self height * 0.6))
		  rounded