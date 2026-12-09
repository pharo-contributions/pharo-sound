subscribing
whenErrorDo: aBlock

	^ announcer when: MIDIInputError do: [ :announcement | aBlock value: announcement error ] for: aBlock