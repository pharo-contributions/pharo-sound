file i/o
storeAIFFOnFileNamed: fileName
	"Store this sound as a AIFF file of the given name."

	| f |
	f := fileName asFileReference ensureDelete; binaryWriteStream.
	[ self storeAIFFSamplesOn: f ]
		ensure: [ f close ]
