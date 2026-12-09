instance creation
channel: aChannel data: aByte data: anotherByte

	^ self bytes: {
			  (self statusFor: aChannel).
			  (aByte bitAnd: 127).
			  (anotherByte bitAnd: 127) }