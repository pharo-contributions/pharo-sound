other
closeFile
	"Update the Sun audio file header to reflect the final size of the sound data, then close my stream."

	self ensureOpen.
	self updateHeaderDataSize.
	stream close.
