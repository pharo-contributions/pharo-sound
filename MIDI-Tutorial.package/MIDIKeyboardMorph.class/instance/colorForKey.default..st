drawing
colorForKey: aKey default: aColor

	^ (keyboardState notNil and: [ keyboardState isNoteOnForAnyChannel: aKey ])
		  ifTrue: [ Color orange ]
		  ifFalse: [ aColor ]