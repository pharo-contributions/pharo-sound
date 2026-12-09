ffi calls
createVirtualOutput: name

	^ self ffiCall: #( int Pm_CreateVirtualOutput (String name, NULL, NULL) )