parsing
parseAIFF: aStream into: info 
    self readFormHeaderFrom: aStream.
    [ aStream atEnd ] whileFalse: [
        self readNextChunkFrom: aStream into: info ]