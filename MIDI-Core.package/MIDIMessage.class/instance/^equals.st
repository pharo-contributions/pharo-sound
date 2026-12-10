comparing
= aMessage
	"Messages are equal when their bytes are; the timestamp is ignored"

	^ self class = aMessage class and: [ bytes = aMessage bytes ]