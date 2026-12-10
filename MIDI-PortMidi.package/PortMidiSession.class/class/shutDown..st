system startup
shutDown: quitting

	quitting ifTrue: [ current ifNotNil: [ :session | session stop ] ]