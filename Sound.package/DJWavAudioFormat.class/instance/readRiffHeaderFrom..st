reading
readRiffHeaderFrom: aStream 
    (self readFourCC: aStream) = 'RIFF'
        ifFalse: [ ^ self error: 'Not a RIFF file' ].
    self readLittleEndian32: aStream.   "skip file size field"
    (self readFourCC: aStream) = 'WAVE'
        ifFalse: [ ^ self error: 'Not a WAVE file' ]
