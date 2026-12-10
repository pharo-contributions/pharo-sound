sending
allNotesOff

	1 to: 16 do: [ :channel | self send: (MIDIControlChange allNotesOff: channel) ]