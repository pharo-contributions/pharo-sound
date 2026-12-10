reading
readBigEndian32: aStream 
    ^ ((aStream next bitShift: 24)
        + (aStream next bitShift: 16)
        + (aStream next bitShift: 8)
        + aStream next)