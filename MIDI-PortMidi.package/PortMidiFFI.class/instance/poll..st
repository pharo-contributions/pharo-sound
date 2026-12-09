ffi calls
poll: stream

	^ self ffiCall: #( int Pm_Poll (void * stream) )