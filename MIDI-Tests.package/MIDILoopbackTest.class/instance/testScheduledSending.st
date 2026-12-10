tests
testScheduledSending

	| scheduled start |
	output close.
	scheduled := MIDIOutput open: (MIDIOutput devices detect: [ :each | each name = self loopbackName ]) latency: 1.
	[
		start := scheduled now.
		scheduled send: (MIDINoteOn key: 60 velocity: 1 channel: 1) at: start + 100.
		self waitFor: 1.
		self assert: received size equals: 1.
		self assert: received first timestamp - start >= 95 ] ensure: [ scheduled close ]