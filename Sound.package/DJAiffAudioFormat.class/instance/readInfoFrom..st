reading
readInfoFrom: aFileReference

	| info stream |
	info := DJAudioFileInfo new.
	info filePath: aFileReference fullName.
	stream := aFileReference binaryReadStream.
	[ self parseAIFF: stream into: info ]
		on: Error
		do: [ :e |
				InformativeNotification signal: 'DJAiffAudioFormat error: ' , e messageText.
				stream close.
				^ nil ].
	stream close.
	^ info