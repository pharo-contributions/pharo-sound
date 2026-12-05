file i/o
storeSunAudioOnFileNamed: fileName
	"Store this sound as an uncompressed Sun audio file of the given name."

	| f |
	f := fileName asFileReference ensureDelete; binaryWriteStream.
	[ self storeSunAudioSamplesOn: f]
		ensure: [ f close ]