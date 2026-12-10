registering
remove: anInput

	mutex critical: [ inputs remove: anInput ifAbsent: [ ] ]