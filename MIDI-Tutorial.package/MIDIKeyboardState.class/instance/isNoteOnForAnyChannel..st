testing
isNoteOnForAnyChannel: aKey

	^ keysDown anySatisfy: [ :each | each includes: aKey ]