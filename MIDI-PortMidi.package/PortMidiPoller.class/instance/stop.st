running
stop
	"Terminating a process blocked inside the queue or the mutex can leave them locked:
	start again with fresh ones (pending announcements are dropped, as every port is closing anyway)"

	pollProcess ifNotNil: [ :process | process terminate ].
	deliveryProcess ifNotNil: [ :process | process terminate ].
	pollProcess := deliveryProcess := nil.
	mutex := Mutex new.
	queue := SharedQueue new