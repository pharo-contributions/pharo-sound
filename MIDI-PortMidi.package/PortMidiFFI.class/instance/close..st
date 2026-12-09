ffi calls
close: stream

	^ self ffiCall: #( int Pm_Close (void * stream) )