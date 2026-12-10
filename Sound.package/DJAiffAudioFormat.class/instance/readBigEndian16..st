reading
readBigEndian16: aStream 
    ^ (aStream next bitShift: 8) + aStream next