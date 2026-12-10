ffi calls
hasHostError: stream

	^ self ffiCall: #( int Pm_HasHostError (void * stream) )