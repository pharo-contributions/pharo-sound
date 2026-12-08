api
sendMessage: aByteArray
	"Deprecated: use MIDIOutput>>send: with a MIDIMessage"

	port send: (MIDIMessage fromBytes: aByteArray)