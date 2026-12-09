ffi calls
timeStart

	^ self ffiCall: #( int Pt_Start (int 1, NULL, NULL) )