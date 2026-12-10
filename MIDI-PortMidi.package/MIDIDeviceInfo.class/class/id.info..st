instance creation
id: anId info: aDeviceInfoStruct

	aDeviceInfoStruct isNull ifTrue: [ PortMidiError new signalCode: -9999 ].
	^ self new
		  setId: anId
		  name: aDeviceInfoStruct nameString
		  interface: aDeviceInfoStruct interfaceString
		  direction: aDeviceInfoStruct direction
		  virtual: aDeviceInfoStruct is_virtual = 1