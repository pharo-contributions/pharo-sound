menu
saveToDisk: evt
	| newName |
	newName := UIManager default request: 'Please confirm name for save...' translated
						initialAnswer: soundName.
	newName isEmptyOrNil ifTrue: [^ self].
	(newName , '.fmp') asFileReference ensureDelete;
		writeStreamDo: [ :f | sound storeOn: f ]