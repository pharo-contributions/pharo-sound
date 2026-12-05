reading
readLittleEndian32: aStream 
    | b0 b1 b2 b3 |
    b0 := aStream next. b1 := aStream next.
    b2 := aStream next. b3 := aStream next.
    ^ (b3 bitShift: 24) + (b2 bitShift: 16) + (b1 bitShift: 8) + b0