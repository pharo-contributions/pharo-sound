tests
testGlissando

	| event |
	morph pressKey: 48.
	event := MouseMoveEvent basicNew
		         setType: #mouseMove
		         startPoint: 0 @ 0
		         endPoint: 24 + 5 @ 90
		         trail: #(  )
		         buttons: 4
		         hand: nil
		         stamp: 0.
	morph mouseMove: event.
	self deny: (monitor keyboardState isNoteOnForAnyChannel: 48).
	self assert: (monitor keyboardState isNoteOn: 50 channel: 1)