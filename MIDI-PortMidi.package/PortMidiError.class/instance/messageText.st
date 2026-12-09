accessing
messageText

	^ String streamContents: [ :s |
			  s << (PortMidiFFI uniqueInstance errorText: code) << ' (' << code printString << ')'.
			  hostText ifNotEmpty: [ s << ': ' << hostText ] ]