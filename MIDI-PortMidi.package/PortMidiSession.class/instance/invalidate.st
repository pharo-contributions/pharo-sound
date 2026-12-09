lifecycle
invalidate
	"After an image restart, external handles are dead: forget them without calling PortMidi"

	ports do: [ :each | each invalidate ].
	ports removeAll.
	started := false