opening
close

	self isOpen ifFalse: [ ^ self ].
	self closing.
	[ session check: (self library close: stream) ] ensure: [
			stream := nil.
			session unregister: self ].
	ownsDevice ifTrue: [ session call: [ :library | library deleteVirtual: device id ] ]