file i/o
storeWAVOnFileNamed: fileName
	"Store this sound as a 16-bit Windows WAV file of the given name."

	| f |
	f := fileName asFileReference ensureDelete; binaryWriteStream.
	[ self storeWAVSamplesOn: f ]
		ensure: [ f close ]