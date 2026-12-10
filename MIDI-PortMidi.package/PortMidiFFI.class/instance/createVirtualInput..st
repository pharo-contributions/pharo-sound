ffi calls
createVirtualInput: name

	^ self ffiCall: #( int Pm_CreateVirtualInput (String name, NULL, NULL) )