other
ensureOpen
	"Ensure that my stream is still open."

	((stream respondsTo: #closed) and: [ stream closed ])
		ifTrue: [ self error: 'the audio stream has already been closed' ]