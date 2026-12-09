ffi calls
setFilter: stream mask: mask

	^ self ffiCall: #( int Pm_SetFilter (void * stream, int mask) )