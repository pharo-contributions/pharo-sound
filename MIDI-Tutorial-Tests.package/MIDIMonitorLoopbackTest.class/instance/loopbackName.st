accessing
loopbackName

	^ OSPlatform current isWindows
		  ifTrue: [ 'loopMIDI Port 1' ]
		  ifFalse: [ 'IAC Driver Bus 1' ]