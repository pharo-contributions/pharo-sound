parsing
parseLIST: aStream size: chunkSize into: info 
    | listType startPos |
    listType := self readFourCC: aStream.
    listType = 'INFO' ifFalse: [
        "not an INFO list — skip remaining bytes"
        aStream skip: chunkSize - 4.
        ^ self ].
    startPos := aStream position.
    [ aStream position < (startPos + chunkSize - 4) ] whileTrue: [
        self readINFOSubchunkFrom: aStream into: info ]