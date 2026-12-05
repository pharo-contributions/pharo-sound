parsing
parseChunk: chunkId size: chunkSize from: aStream into: info 
    chunkId = 'fmt ' ifTrue: [
        ^ self parseFMT: aStream size: chunkSize into: info ].
    chunkId = 'data' ifTrue: [
        ^ self parseDATA: aStream size: chunkSize into: info ].
    chunkId = 'LIST' ifTrue: [
        ^ self parseLIST: aStream size: chunkSize into: info ].
    "unknown chunk — skip"
    aStream skip: chunkSize