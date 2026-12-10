ffi calls
hostErrorText: buffer size: length

	^ self ffiCall: #( void Pm_GetHostErrorText (void * buffer, uint length) )