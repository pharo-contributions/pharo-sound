instance creation
id: anId info: aPmDeviceInfo

	aPmDeviceInfo isNull ifTrue: [ PortMidiError new signalCode: -9999 ].
	^ self new
		  setId: anId
		  name: aPmDeviceInfo nameString
		  interface: aPmDeviceInfo interfaceString
		  direction: aPmDeviceInfo direction
		  virtual: aPmDeviceInfo is_virtual = 1