tests
testEveryKindLoopsBack

	| sent |
	sent := {
		        (MIDINoteOn key: 60 velocity: 100 channel: 3).
		        MIDIClock new.
		        (MIDIProgramChange program: 7 channel: 1).
		        (MIDISysEx data: ((1 to: 1000) collect: [ :i | i \\ 128 ])).
		        (MIDIPitchBend value: 9000 channel: 2).
		        (MIDIControlChange controller: 7 value: 1 channel: 16) }.
	output sendAll: sent.
	self waitFor: sent size.
	self assert: received asArray equals: sent