ffi calls
synchronize: stream

	^ self ffiCall: #( int Pm_Synchronize (void * stream) )