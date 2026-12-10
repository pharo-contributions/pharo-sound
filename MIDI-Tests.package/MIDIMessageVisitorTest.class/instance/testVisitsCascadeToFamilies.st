tests
testVisitsCascadeToFamilies

	| visitor |
	visitor := MIDITestVisitor new.
	self assert: (visitor visit: (MIDINoteOn key: 1 velocity: 1 channel: 1)) equals: #note.
	self assert: (visitor visit: (MIDINoteOff key: 1 channel: 1)) equals: #note.
	self assert: (visitor visit: MIDIClock new) equals: #realtime.
	self assert: (visitor visit: MIDIStop new) equals: #realtime.
	self assert: (visitor visit: (MIDIControlChange allNotesOff: 1)) equals: #other.
	self assert: (visitor visit: (MIDISysEx data: #[ 1 ])) equals: #other.
	self assert: (visitor value: MIDIClock new) equals: #realtime