private - accessing
groups: spec

	spec group: 'Core' with: #( 'Sound' ).
	spec group: 'MIDI' with: #( 'MIDI-Core' 'MIDI-PortMidi' 'PortMidiDemo' ).
	spec group: 'Tests' with: #( 'MIDI-Tests' ).
	spec group: 'UI' with: #( 'SoundMorphicUserInterface' ).
	spec group: 'default' with: #( 'Core' 'MIDI' 'UI' 'Tests' )