ffi calls
timeStarted

	^ self ffiCall: #( int Pt_Started () )