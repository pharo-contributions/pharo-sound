private - accessing
packages: spec

	spec package: 'Sound'.
	spec package: 'PortMidiDemo'.
	spec
		package: 'SoundMorphicUserInterface'
		with: [ spec requires: #( 'Sound' 'PortMidiDemo' ) ]