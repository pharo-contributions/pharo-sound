ffi calls
writeSysEx: stream at: when bytes: bytes

	^ self ffiCall: #( int Pm_WriteSysEx (void * stream, int when, void * bytes) )