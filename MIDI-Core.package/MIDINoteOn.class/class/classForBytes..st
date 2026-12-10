instance creation
classForBytes: aByteArray
	"A note on with velocity 0 means note off"

	^ aByteArray third = 0
		  ifTrue: [ MIDINoteOff ]
		  ifFalse: [ self ]