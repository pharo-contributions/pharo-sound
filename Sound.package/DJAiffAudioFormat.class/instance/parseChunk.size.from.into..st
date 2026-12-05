parsing
parseChunk: chunkId size: chunkSize from: aStream into: info

	 chunkId = 'COMM' ifTrue: [
        ^ self parseCOMM: aStream size: chunkSize into: info ].
    chunkId = 'SSND' ifTrue: [
        ^ self parseSSND: aStream size: chunkSize into: info ].
    chunkId = 'NAME' ifTrue: [
        ^ info metadata at: 'title'   put: (self readText: aStream size: chunkSize) ].
    chunkId = 'AUTH' ifTrue: [
        ^ info metadata at: 'artist'  put: (self readText: aStream size: chunkSize) ].
    chunkId = 'ANNO' ifTrue: [
        ^ info metadata at: 'comment' put: (self readText: aStream size: chunkSize) ].
    "unknown chunk — skip content only; padding handled by caller"
    aStream skip: chunkSize