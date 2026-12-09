accessing
keyboardState: aKeyboardState

	keyboardState ifNotNil: [ keyboardState unsubscribe: self ].
	keyboardState := aKeyboardState.
	keyboardState whenChangedDo: [ :change | self changed ] for: self