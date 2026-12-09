utilities
copyPortMidiLibrary
	"Copy the PortMidi library for the current platform from the Git repository to the image directory, where PortMidiLibrary finds it."

	| relativePath root |
	relativePath := self portMidiLibraryPath.
	relativePath ifNil: [ ^ self warnCopyFailed: 'unsupported platform' ].
	root := self repositoryDirectory.
	root ifNil: [ ^ self warnCopyFailed: 'repository not found' ].
	self copyLibrary: root / relativePath to: FileLocator imageDirectory asFileReference