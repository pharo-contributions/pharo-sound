ffi calls
openInput: holder device: id bufferSize: size
	"holder receives the PortMidiStream*; NULL time proc means PortTime"

	^ self ffiCall: #( int Pm_OpenInput (void * holder, int id, NULL, int size, NULL, NULL) )