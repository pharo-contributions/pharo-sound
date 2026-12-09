registering
add: anInput

	mutex critical: [ inputs add: anInput ].
	self ensureRunning