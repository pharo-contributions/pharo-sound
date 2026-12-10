receiving
receive: aMessage from: aSourceName
	"The single entry point for every MIDI message, whatever its source.
	Messages built in Pharo carry timestamp 0 ('unscheduled'); they are stamped with the PortTime clock here,
	so that they sort into the same timeline as the hardware-stamped messages from the input."

	| stamped entry |
	stamped := (aMessage timestamp ifNil: [ 0 ]) = 0
		           ifTrue: [ aMessage withTimestamp: self now ]
		           ifFalse: [ aMessage ].
	keyboardState processMessage: stamped.
	entry := MIDIMonitorEntry message: stamped source: aSourceName.
	entries addFirst: entry.
	entries size > self maxEntries ifTrue: [ entries removeLast ].
	announcer announce: (MIDIMonitorEntryAdded entry: entry)