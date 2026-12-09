testing
isRunning

	^ (self isAlive: pollProcess) and: [ self isAlive: deliveryProcess ]