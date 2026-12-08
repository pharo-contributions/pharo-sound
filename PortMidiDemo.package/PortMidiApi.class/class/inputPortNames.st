api
inputPortNames

	^ (MIDIInput devices collect: [ :each | each name ]) asArray