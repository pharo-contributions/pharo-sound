reading
readLittleEndian16: aStream 
    | b0 b1 |
    b0 := aStream next.
    b1 := aStream next.
    ^ (b1 bitShift: 8) + b0