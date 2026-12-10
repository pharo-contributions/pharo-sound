ffi calls
read: stream into: buffer size: length
	"Answers the number of PmEvents read, or a negative PmError"

	^ self ffiCall: #( int Pm_Read (void * stream, void * buffer, int length) )