tests
testVirtualOutputLifecycle

	| port |
	OSPlatform current isWindows ifTrue: [ ^ self skip: 'PortMidi has no virtual ports on Windows' ].
	(OSPlatform current isUnix and: [ OSPlatform current isMacOS not and: [ '/dev/snd/seq' asFileReference exists not ] ]) ifTrue: [
		^ self skip: 'no ALSA sequencer (/dev/snd/seq), e.g. on a CI runner' ].
	port := MIDIOutput createVirtual: 'PharoMIDITest'.
	[
		self assert: port isOpen.
		self assert: port device isVirtual.
		self assert: (MIDIOutput devices includes: port device) ] ensure: [ port close ].
	self deny: port isOpen.
	self deny: (MIDIOutput devices anySatisfy: [ :each | each name = 'PharoMIDITest' ])