initialization
initializePresenters

	inputLabel := self newLabel label: 'MIDI input:'.
	inputList := self newDropList
		             items: monitor availableInputs;
		             display: [ :device | device name ];
		             yourself.
	keyboard := self newMorph
		            morph: (MIDIKeyboardMorph new
				             keyboardState: monitor keyboardState;
				             target: monitor;
				             yourself);
		            yourself.
	messageList := self newList
		               display: [ :entry | monitor descriptionOf: entry ];
		               yourself