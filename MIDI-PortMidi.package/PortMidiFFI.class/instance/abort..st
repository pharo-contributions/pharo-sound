ffi calls
abort: stream

	^ self ffiCall: #( int Pm_Abort (void * stream) )