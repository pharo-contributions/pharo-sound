class initialization
buildStatusTable
	"Map every status byte to the concrete class that represents it; data bytes and undefined statuses map to MIDIUndefined."

	StatusTable := Array new: 256 withAll: MIDIUndefined.
	(self allSubclasses reject: [ :each | each isAbstract ]) do: [ :each |
		each statuses do: [ :status | StatusTable at: status + 1 put: each ] ]