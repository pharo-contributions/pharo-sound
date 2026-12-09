byte actions
realtime: aByte
	"Realtime bytes may sit inside any message: deliver at once, leave the state alone"

	self emit: (ByteArray with: aByte) at: timestamp