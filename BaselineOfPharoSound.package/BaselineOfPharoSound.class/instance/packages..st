private - accessing
packages: spec

	spec package: 'Sound'.
	spec package: 'MIDI-Core'.
	spec package: 'MIDI-PortMidi' with: [ spec requires: #( 'MIDI-Core' ) ].
	spec package: 'MIDI-Tests' with: [ spec requires: #( 'MIDI-PortMidi' ) ].
	spec package: 'PortMidiDemo' with: [ spec requires: #( 'MIDI-PortMidi' ) ].
	spec package: 'SoundMorphicUserInterface' with: [ spec requires: #( 'Sound' 'PortMidiDemo' ) ]