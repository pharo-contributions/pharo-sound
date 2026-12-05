reading
readSampleFrom: aStream bytes: n 
    "One signed little-endian PCM sample of n bytes."
    | value shift range |
    value := 0. shift := 0.
    n timesRepeat: [
        value := value + (aStream next bitShift: shift).
        shift := shift + 8 ].
    range := 1 bitShift: n * 8.
    ^ value >= (range // 2) ifTrue: [ value - range ] ifFalse: [ value ]
