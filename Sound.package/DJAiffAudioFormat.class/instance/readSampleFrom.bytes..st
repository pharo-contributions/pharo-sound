reading
readSampleFrom: aStream bytes: n 
    "One signed big-endian PCM sample of n bytes."
    | value range |
    value := 0.
    n timesRepeat: [ value := (value bitShift: 8) + aStream next ].
    range := 1 bitShift: n * 8.
    ^ value >= (range // 2) ifTrue: [ value - range ] ifFalse: [ value ]