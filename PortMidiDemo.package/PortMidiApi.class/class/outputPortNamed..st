api
outputPortNamed: aName
	"Deprecated: use MIDIOutput named:"

	^ PortMidiOutputPort new
		  portName: aName;
		  yourself