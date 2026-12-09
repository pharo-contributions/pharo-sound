An on-screen piano keyboard (JUCE: MidiKeyboardComponent).

I am a View of a MIDIKeyboardState: I draw the keys it says are down and redraw when it announces a change (Observer). I never change the state myself. When you play me with the mouse, I build a MIDINoteOn / MIDINoteOff and hand it to my target, which must understand #receive:from: (usually a MIDIMonitor). That keeps the on-screen keyboard and a hardware keyboard on exactly the same code path.

	MIDIKeyboardMorph new
		keyboardState: aMonitor keyboardState;
		target: aMonitor;
		openInWindow.

Dragging the mouse across the keys plays a glissando.