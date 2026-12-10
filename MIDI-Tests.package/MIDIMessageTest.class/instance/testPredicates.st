tests
testPredicates

	| note cc |
	note := MIDINoteOn key: 60 velocity: 100 channel: 1.
	cc := MIDIControlChange allNotesOff: 1.
	self
		assert: note isNoteOn;
		assert: note isNoteOnOrOff;
		assert: note isChannelMessage;
		deny: note isController.
	self
		assert: cc isController;
		assert: cc isAllNotesOff;
		deny: cc isAllSoundOff.
	self assert: (MIDIControlChange controller: 64 value: 127 channel: 1) isSustainPedalOn.
	self
		assert: MIDIClock new isRealtime;
		assert: MIDIClock new isClock;
		deny: MIDIClock new isStart.
	self
		assert: (MIDISysEx data: #[ 1 ]) isSysEx;
		assert: (MIDISysEx data: #[ 1 ]) isSystemCommon.
	self
		assert: (note isForChannel: 1);
		deny: (note isForChannel: 2).
	self assert: MIDIClock new channel equals: 0