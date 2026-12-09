I am the application model of the "Handling MIDI events" tutorial (JUCE: MainContentComponent minus its widgets).

I am a Mediator. All MIDI goes through ONE entry point, #receive:from:, whether it comes from the selected input port or from the on-screen keyboard. There it updates the MIDIKeyboardState, goes into the log, and is announced to the views. Because every message carries its source, the JUCE tutorial's isAddingFromMidiInput flag (and its ScopedValueSetter) has nothing left to do.

	monitor := MIDIMonitor new.
	monitor selectInput: MIDIDeviceInfo inputs first.
	monitor whenEntryAddedDo: [ :ann | ann entry traceCr ] for: self.
	...
	monitor close.

Threads: by default, messages from the input are handed over to the UI process (see MIDIDeferredHandler). Tests switch this off with #deliversInUIProcess: false.