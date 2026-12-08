private - accessing
packages: spec

	spec package: 'Sound'.
	spec package: 'Sound-Tests' with: [ spec requires: #( 'Sound' ) ].
	spec package: 'MIDI-Core'.
	spec package: 'MIDI-PortMidi' with: [ spec requires: #( 'MIDI-Core' ) ].
	spec package: 'MIDI-Tests' with: [ spec requires: #( 'MIDI-PortMidi' ) ].
	spec package: 'MIDI-Tutorial' with: [ spec requires: #( 'MIDI-PortMidi' ) ].
	spec package: 'MIDI-Tutorial-Tests' with: [ spec requires: #( 'MIDI-Tutorial' ) ].
	spec package: 'PortMidiDemo' with: [ spec requires: #( 'MIDI-PortMidi' ) ].
	spec package: 'SoundMorphicUserInterface' with: [ spec requires: #( 'Sound' 'PortMidiDemo' ) ]