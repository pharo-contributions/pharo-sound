reading
readText: aStream size: size 
    | bytes |
    bytes := aStream next: size.
    ^(bytes select: [ :b | b ~= 0 ]) asString trimmed