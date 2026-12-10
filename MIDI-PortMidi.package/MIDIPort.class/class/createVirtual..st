instance creation
createVirtual: aName
	"Create a device other applications see as aName; it is deleted when I am closed"

	| session |
	session := PortMidiSession current.
	^ self new
		  setDevice: (session deviceAt: (session call: [ :library | self createVirtualNamed: aName in: library ]));
		  ownDevice;
		  open;
		  yourself