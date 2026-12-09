ffi calls
deviceInfo: id

	^ self ffiCall: #( PortMidiDeviceInfoStruct * Pm_GetDeviceInfo (int id) )