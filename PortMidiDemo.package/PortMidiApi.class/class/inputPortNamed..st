api
inputPortNamed: aName
	"Deprecated: use MIDIInput named:"

	^ PortMidiInputPort new
		  portName: aName;
		  yourself