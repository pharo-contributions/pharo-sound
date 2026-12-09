ffi calls
write: stream events: buffer size: length

	^ self ffiCall: #( int Pm_Write (void * stream, void * buffer, int length) )