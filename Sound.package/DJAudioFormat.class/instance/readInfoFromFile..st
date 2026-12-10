reading
readInfoFromFile: aFileReference 
    formats do: [ :fmt |
        (fmt canHandleFile: aFileReference) ifTrue: [
            ^fmt readInfoFrom: aFileReference
        ]
    ].
    ^nil