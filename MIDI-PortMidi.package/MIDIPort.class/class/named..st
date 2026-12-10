instance creation
named: aName

	^ self open: (self devices detect: [ :each | each name = aName ] ifNone: [ NotFound signalFor: aName in: self devices ])