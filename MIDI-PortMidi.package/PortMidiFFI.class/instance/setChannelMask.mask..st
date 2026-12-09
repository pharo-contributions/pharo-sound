ffi calls
setChannelMask: stream mask: mask

	^ self ffiCall: #( int Pm_SetChannelMask (void * stream, int mask) )