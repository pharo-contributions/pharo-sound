accessing
phaseInSeconds

	^ phase ifNil: [ nil ] ifNotNil: [ :each | (each / frameRate) asFloat ]