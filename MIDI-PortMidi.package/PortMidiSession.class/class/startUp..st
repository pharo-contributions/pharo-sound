system startup
startUp: resuming

	resuming ifTrue: [ current ifNotNil: [ :session | session invalidate ] ]