playing
pressKey: aKey

	aKey ifNil: [ ^ self ].
	heldKey := aKey.
	self send: (MIDINoteOn key: aKey velocity: velocity channel: channel)