testing
isAlive: aProcess

	^ aProcess notNil and: [ aProcess isTerminated not ]