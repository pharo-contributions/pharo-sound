testing
isNoteOn: aKey channel: aChannel

	^ (keysDown at: aChannel) includes: aKey