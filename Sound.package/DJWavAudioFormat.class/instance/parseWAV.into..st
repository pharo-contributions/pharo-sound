parsing
parseWAV: aStream into: info 
    self readRiffHeaderFrom: aStream.
    [ aStream atEnd ] whileFalse: [
        self readNextChunkFrom: aStream into: info ]
