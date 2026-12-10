ffi calls
pmTerminate

	^ self ffiCall: #( int Pm_Terminate () )