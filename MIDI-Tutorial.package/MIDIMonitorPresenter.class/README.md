The window of the "Handling MIDI events" tutorial: a list to pick the MIDI input, an on-screen keyboard, and a log of every message with its timecode and source.

	MIDIMonitorPresenter open.

I am only the View/Controller layer. All MIDI logic lives in my MIDIMonitor (the Model), which can be used and tested without any window.