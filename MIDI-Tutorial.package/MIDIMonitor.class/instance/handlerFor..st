private
handlerFor: aBlock
	"Strategy point: hop to the UI process, or deliver in place."

	^ deliversInUIProcess
		  ifTrue: [ MIDIDeferredHandler on: aBlock ]
		  ifFalse: [ aBlock ]