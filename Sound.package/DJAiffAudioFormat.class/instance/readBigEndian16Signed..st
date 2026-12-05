reading
readBigEndian16Signed: aStream 
    | val |
    val := self readBigEndian16: aStream.
    val >= 16r8000 ifTrue: [ val := val - 16r10000 ].
    ^ val