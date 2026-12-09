I receive MIDI. PortMidiPoller reads me; the MIDIMessageReceived announcements are delivered from a user-priority process, so handlers may be slow or fail without stopping input.

	(MIDIInput named: 'IAC Driver Bus 1') whenMessageDo: [ :msg | msg traceCr ].