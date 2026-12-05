instance creation
onFileNamed: fileName
	"Answer an instance of me on a newly created file with the given name."

	| file |
	file := fileName asFileReference ensureDelete; binaryWriteStream.
	^ self new setStream: file
