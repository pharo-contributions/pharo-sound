utilities
portMidiLibraryPath
	"Answer the path, relative to the repository root, of the PortMidi library for the current platform.
	The macOS library is universal (arm64 + x86_64); the Linux and Windows ones are x86_64.
	The file names match PortMidiLibrary>>#macLibraryName, #unixLibraryName and #win32LibraryName."

	| platform |
	platform := OSPlatform current.
	platform isMacOS ifTrue: [ ^ 'portmidiBuild/libportmidi.2.0.3.dylib' ].
	platform isWindows ifTrue: [ ^ 'portmidiBuild/portmidi.dll' ].
	platform isUnix ifTrue: [ ^ 'portmidiBuild/portmidi-ubuntu-latest/libportmidi.so' ].
	^ nil