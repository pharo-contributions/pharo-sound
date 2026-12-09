formatting
timecode: milliseconds
	"Answer hh:mm:ss.mmm, as in the JUCE tutorial."

	| ms |
	ms := milliseconds max: 0.
	^ String streamContents: [ :stream |
			  stream
				  << (ms // 3600000 \\ 24 printPaddedWith: $0 to: 2);
				  << ':';
				  << (ms // 60000 \\ 60 printPaddedWith: $0 to: 2);
				  << ':';
				  << (ms // 1000 \\ 60 printPaddedWith: $0 to: 2);
				  << '.';
				  << (ms \\ 1000 printPaddedWith: $0 to: 3) ]