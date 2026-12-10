accessing
direction

	^ self input = 1
		  ifTrue: [ #input ]
		  ifFalse: [ #output ]