I remember which keys are held down on each of the 16 MIDI channels (JUCE: MidiKeyboardState). I am the Model; a MIDIKeyboardMorph is one of my Views.

I am a MIDIMessageVisitor, so I understand #value: and can subscribe to an input directly:
	input whenMessageDo: aKeyboardState.
I override only visitNoteOn:, visitNoteOff: and visitControlChange:. Every other kind of message falls through to the do-nothing #visitMessage:.

When a key really changes, I announce MIDIKeyPressed or MIDIKeyReleased (Observer). A repeated note-on for a key that is already down announces nothing.

Threads: I am not thread-safe. Change me from one process only. MIDIMonitor makes sure that is the UI process.