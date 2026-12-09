polling
poll
	"Read everything pending; called by PortMidiPoller only"

	| count |
	[
		count := session check: (self library read: stream into: buffer size: self class eventsPerRead).
		count > 0 ] whileTrue: [ 0 to: count - 1 do: [ :index | self parseEventAt: index * 8 ] ]