ffi calls
openOutput: holder device: id bufferSize: size latency: latency
	"latency 0 sends immediately and ignores timestamps"

	^ self ffiCall: #( int Pm_OpenOutput (void * holder, int id, NULL, int size, NULL, NULL, int latency) )