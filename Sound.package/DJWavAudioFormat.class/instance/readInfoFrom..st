reading
readInfoFrom: aFileReference

	 | info stream |
    info := DJAudioFileInfo new.
    info filePath: aFileReference fullName.
    stream := aFileReference binaryReadStream.
    [
        self parseWAV: stream into: info
    ] on: Error do: [ :e |
        self inform: 'DJWavAudioFormat error: ' , e messageText.
        stream close.
        ^ nil
    ].
    stream close.
    ^ info