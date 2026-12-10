printing
descriptionSince: startMilliseconds
	"JUCE: addMessageToList()"

	^ (self class timecode: self timestamp - startMilliseconds) , ' - ' , message description , ' (' , source , ')'