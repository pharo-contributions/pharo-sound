parsing
parseFMT: aStream size: chunkSize into: info 
    | audioFormat |
    audioFormat := self readLittleEndian16: aStream.
    info numChannels:  (self readLittleEndian16: aStream).
    info sampleRate:   (self readLittleEndian32: aStream).
    self readLittleEndian32: aStream.   "byteRate — skip"
    self readLittleEndian16: aStream.   "blockAlign — skip"
    info bitsPerSample: (self readLittleEndian16: aStream).
    info usesFloatingPoint: (audioFormat = 3).
    "skip any extra fmt bytes (e.g. extensible format)"
    chunkSize > 16 ifTrue: [ aStream skip: chunkSize - 16 ]