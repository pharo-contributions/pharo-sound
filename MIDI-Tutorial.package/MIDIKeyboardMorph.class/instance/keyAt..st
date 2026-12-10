geometry
keyAt: aPoint
	"Answer the MIDI key under aPoint, or nil. Black keys lie on top, so they are hit first."

	0 to: whiteKeyCount - 1 do: [ :index |
			((self hasBlackKeyAfter: index) and: [ (self blackKeyRectAt: index) containsPoint: aPoint ]) ifTrue: [
				^ (self keyForWhiteIndex: index) + 1 ] ].
	0 to: whiteKeyCount - 1 do: [ :index |
	((self whiteKeyRectAt: index) containsPoint: aPoint) ifTrue: [ ^ self keyForWhiteIndex: index ] ].
	^ nil