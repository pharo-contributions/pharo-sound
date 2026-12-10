devices
deviceAt: anId

	^ MIDIDeviceInfo id: anId info: (self ensureStarted library deviceInfo: anId)