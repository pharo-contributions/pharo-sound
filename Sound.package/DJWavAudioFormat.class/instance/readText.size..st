reading
readText: aStream size: aSize 
    | bytes |
    bytes := aStream next: aSize.
    ^ (bytes select: [ :b | b ~= 0 ]) asString trimmed