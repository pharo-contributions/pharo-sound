query metadata
title  

    ^metadata at: 'title' ifAbsent: [
        filePath ifNil: [ '' ] ifNotNil: [ :p | p asFileReference basenameWithoutExtension ] ]
