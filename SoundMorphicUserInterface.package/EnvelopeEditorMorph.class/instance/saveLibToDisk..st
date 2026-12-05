menu
saveLibToDisk: evt
	"Save the library to disk"

	| newName snd |
	newName := UIManager default request: 'Please confirm name for library...' translated
						initialAnswer: 'MySounds'.
	newName isEmptyOrNil ifTrue: [^ self].
	(newName , '.fml') asFileReference ensureDelete; writeStreamDo: [ :f | | chunks |
		chunks := ChunkWriteStream on: f.
		AbstractSound soundNames do:
			[:name | snd := AbstractSound soundNamed: name.
			chunks nextPut: 'AbstractSound soundNamed: ' , name printString , ' put: ' , snd storeString.
			f cr; cr ] ]