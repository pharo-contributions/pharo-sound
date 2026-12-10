running
deliver: anAnnouncement
	"Last line of defence: a failure must never kill the delivery process"

	[ anAnnouncement input announcer announce: anAnnouncement ]
		on: Error
		do: [ :error | self handlerFailed: error ]