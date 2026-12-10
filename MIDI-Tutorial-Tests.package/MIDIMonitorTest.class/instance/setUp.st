running
setUp

	super setUp.
	monitor := MIDIMonitor new
		           deliversInUIProcess: false;
		           yourself.
	added := OrderedCollection new.
	monitor whenEntryAddedDo: [ :announcement | added add: announcement entry ] for: self