private - accessing
groups: spec

	spec group: 'Core' with: #( 'Sound' ).
	spec group: 'MIDI' with: #( 'PortMidiDemo' ).
	spec group: 'UI' with: #( 'SoundMorphicUserInterface' ).
	spec group: 'default' with: #( 'Core' 'MIDI' 'UI' )