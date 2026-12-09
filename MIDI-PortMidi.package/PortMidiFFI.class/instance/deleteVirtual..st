ffi calls
deleteVirtual: id

	^ self ffiCall: #( int Pm_DeleteVirtualDevice (int id) )