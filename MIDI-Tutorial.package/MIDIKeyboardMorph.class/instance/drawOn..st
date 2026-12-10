drawing
drawOn: aCanvas

	0 to: whiteKeyCount - 1 do: [ :index |
			| key rect |
			key := self keyForWhiteIndex: index.
			rect := self whiteKeyRectAt: index.
			aCanvas fillRectangle: rect color: (self colorForKey: key default: Color white).
			aCanvas frameRectangle: rect color: Color gray.
			key \\ 12 = 0 ifTrue: [
					aCanvas
						drawString: (MIDIMessage noteName: key)
						at: rect bottomLeft + (3 @ -16)
						font: nil
						color: Color gray ] ].
	0 to: whiteKeyCount - 1 do: [ :index |
			(self hasBlackKeyAfter: index) ifTrue: [
					aCanvas
						fillRectangle: (self blackKeyRectAt: index)
						color: (self colorForKey: (self keyForWhiteIndex: index) + 1 default: Color black) ] ]