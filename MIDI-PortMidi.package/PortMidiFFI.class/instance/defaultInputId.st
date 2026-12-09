ffi calls
defaultInputId

	^ self ffiCall: #( int Pm_GetDefaultInputDeviceID () )