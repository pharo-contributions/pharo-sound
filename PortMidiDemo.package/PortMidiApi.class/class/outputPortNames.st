api
outputPortNames

	^ (MIDIOutput devices collect: [ :each | each name ]) asArray