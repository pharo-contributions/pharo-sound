ffi calls
deviceInfo: id

	^ self ffiCall: #( PmDeviceInfo * Pm_GetDeviceInfo (int id) )