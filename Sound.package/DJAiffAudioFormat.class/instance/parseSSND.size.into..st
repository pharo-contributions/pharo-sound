parsing
parseSSND: aStream size: chunkSize into: info 
    "SSND: offset(4) + blockSize(4) + PCM data, big-endian."
    self readBigEndian32: aStream.   "offset — usually 0"
    self readBigEndian32: aStream.   "blockSize — usually 0"
    info dataOffset: aStream position.   "first PCM byte, after the 8-byte header"
    info dataSize:   chunkSize - 8.      "chunkSize includes those 8 bytes"
    aStream skip: chunkSize - 8          "skip PCM — metadata-only parse"