accessing
hostErrorText

	| buffer |
	buffer := ByteArray new: 256.
	self hostErrorText: buffer size: buffer size.
	^ (buffer copyUpTo: 0) utf8Decoded