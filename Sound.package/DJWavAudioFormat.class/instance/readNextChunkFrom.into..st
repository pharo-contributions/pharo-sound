reading
readNextChunkFrom: aStream into: info 
    | chunkId chunkSize |
    chunkId   := self readFourCC: aStream.
    chunkSize := self readLittleEndian32: aStream.
    self parseChunk: chunkId size: chunkSize from: aStream into: info.
    "WAV chunks are also padded to even byte boundaries"
    (chunkSize odd and: [ aStream atEnd not ])
        ifTrue: [ aStream skip: 1 ]