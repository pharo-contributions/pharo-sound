parsing
readINFOSubchunkFrom: aStream into: info 
    | subId subSize value |
    subId   := self readFourCC: aStream.
    subSize := self readLittleEndian32: aStream.
    value   := self readText: aStream size: subSize.
    subId = 'INAM' ifTrue: [ info metadata at: 'title'  put: value ].
    subId = 'IART' ifTrue: [ info metadata at: 'artist' put: value ].
    "pad to even boundary"
    (subSize odd and: [ aStream atEnd not ])
        ifTrue: [ aStream skip: 1 ]