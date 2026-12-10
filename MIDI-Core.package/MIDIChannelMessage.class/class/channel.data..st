instance creation
channel: aChannel data: aByte

	^ self bytes: {
			  (self statusFor: aChannel).
			  (aByte bitAnd: 127) }