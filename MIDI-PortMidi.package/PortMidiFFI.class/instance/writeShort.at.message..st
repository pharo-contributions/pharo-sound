ffi calls
writeShort: stream at: when message: message

	^ self ffiCall: #( int Pm_WriteShort (void * stream, int when, int message) )