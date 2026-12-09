sending
panic
	"Silence everything on every channel"

	1 to: 16 do: [ :channel |
			self
				send: (MIDIControlChange allSoundOff: channel);
				send: (MIDIControlChange allNotesOff: channel);
				send: (MIDIControlChange resetAllControllers: channel) ]