filtering
applyFilter

	self isOpen ifFalse: [ ^ self ].
	session check: (self library setFilter: stream mask: filter mask).
	session check: (self library setChannelMask: stream mask: channelMask)