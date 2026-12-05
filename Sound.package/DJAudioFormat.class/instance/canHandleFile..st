accessing
canHandleFile: aFileReference 
"Mirrors JUCE AudioFormat::canHandleFile — checks extension only"
    | ext |
    ext := aFileReference extension asLowercase.
    ^self fileExtensions anySatisfy: [ :e | e = ('.' , ext) ]