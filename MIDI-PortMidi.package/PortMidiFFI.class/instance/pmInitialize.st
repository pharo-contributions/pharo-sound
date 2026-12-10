ffi calls
pmInitialize

	^ self ffiCall: #( int Pm_Initialize () )