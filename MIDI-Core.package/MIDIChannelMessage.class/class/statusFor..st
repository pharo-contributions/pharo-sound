private
statusFor: aChannel

	self assert: (aChannel between: 1 and: 16) description: 'MIDI channels are numbered 1 to 16'.
	^ self status + aChannel - 1