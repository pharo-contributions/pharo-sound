playing
releaseKey

	heldKey ifNil: [ ^ self ].
	self send: (MIDINoteOff key: heldKey channel: channel).
	heldKey := nil