parsing
parseCOMM: aStream size: chunkSize into: info 
    info numChannels:    (self readBigEndian16: aStream).
    info lengthInSamples: (self readBigEndian32: aStream).
    info bitsPerSample:  (self readBigEndian16Signed: aStream).
    info sampleRate:     (self read80bitExtendedFrom: aStream)