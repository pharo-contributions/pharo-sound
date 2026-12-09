subscribing
whenChangedDo: aBlock for: aSubscriber

	^ announcer when: MIDIKeyboardStateChanged do: aBlock for: aSubscriber