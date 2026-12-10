lifecycle
refresh
	"PortMidi only rescans devices when re-initialised, which closes every port"

	self
		stop;
		ensureStarted