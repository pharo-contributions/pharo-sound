lifecycle
stop
	"Close every port and release PortMidi"

	ports copy do: [ :each | each close ].
	PortMidiPoller current stop.
	started ifTrue: [ self library pmTerminate ].
	started := false