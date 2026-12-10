tests
testUnknownNameRaisesNotFound

	self should: [ MIDIInput named: 'no such MIDI port' ] raise: NotFound