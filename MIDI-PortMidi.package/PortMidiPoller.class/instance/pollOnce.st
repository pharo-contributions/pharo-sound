running
pollOnce

	(mutex critical: [ inputs copy ]) do: [ :input |
			[ input poll ]
				on: Error
				do: [ :error | self enqueue: (MIDIInputError input: input error: error) ] ]