I wrap a message handler (a block, a MIDIMessageVisitor, a MIDIMessageHandler: anything that understands #value:) and run it in the UI process instead of the caller's (Decorator pattern).

Why: MIDIInput delivers messages from PortMidiPoller's delivery process, not from Morphic's UI process. Widgets and models that the UI also reads must only be changed from the UI process. JUCE solves the same problem by posting a CallbackMessage to the message thread. Pharo's equivalent is UIManager default defer: aBlock.

	input whenMessageDo: (MIDIDeferredHandler on: [ :msg | aWidget show: msg ]).

Keep a reference to me: I am the subscriber that you pass to #unsubscribe:.