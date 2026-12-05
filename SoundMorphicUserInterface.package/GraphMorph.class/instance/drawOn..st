drawing
drawOn: aCanvas 
	| c |
	cachedForm isNil 
		ifTrue: 
			[c := FormCanvas extent: bounds extent.
			c translateBy: bounds origin negated
				during: [:tempCanvas | self drawDataOn: tempCanvas].
			cachedForm := c form].
	aCanvas drawImage: cachedForm at: bounds origin.
	self drawCursorOn: aCanvas