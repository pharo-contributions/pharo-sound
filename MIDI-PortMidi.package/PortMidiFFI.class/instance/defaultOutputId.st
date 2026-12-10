ffi calls
defaultOutputId

	^ self ffiCall: #( int Pm_GetDefaultOutputDeviceID () )