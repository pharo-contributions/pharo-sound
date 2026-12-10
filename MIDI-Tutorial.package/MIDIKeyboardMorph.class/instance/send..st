playing
send: aMessage

	target ifNotNil: [ target receive: aMessage from: self sourceName ]