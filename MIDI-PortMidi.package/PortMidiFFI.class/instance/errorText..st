ffi calls
errorText: code

	^ self ffiCall: #( const char * Pm_GetErrorText (int code) )