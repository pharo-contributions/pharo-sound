devices
selectInput: aDeviceInfo
	"JUCE: setMidiInput(). Stop listening to the previous device, start listening to aDeviceInfo (nil means none)."

	(input notNil and: [ input device = aDeviceInfo ]) ifTrue: [ ^ self ].
	self closeInput.
	aDeviceInfo ifNil: [ ^ self ].
	input := MIDIInput open: aDeviceInfo.
	inputHandler := self handlerFor: [ :message | self receive: message from: aDeviceInfo name ].
	input whenMessageDo: inputHandler