ffi calls
countDevices

	^ self ffiCall: #( int Pm_CountDevices () )