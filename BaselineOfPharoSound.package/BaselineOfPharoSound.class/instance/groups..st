private - accessing
groups: spec

	spec group: 'Core' with: #( 'Sound' ).
	spec group: 'MIDI' with: #( 'MIDI-Core' 'MIDI-PortMidi' 'PortMidiDemo' ).
	spec group: 'Tutorial' with: #( 'MIDI-Tutorial' ).
	spec group: 'Tests' with: #( 'Sound-Tests' 'MIDI-Tests' 'MIDI-Tutorial-Tests' ).
	spec group: 'UI' with: #( 'SoundMorphicUserInterface' ).
	spec group: 'default' with: #( 'Core' 'MIDI' 'Tutorial' 'UI' 'Tests' )