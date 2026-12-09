printing
printDescriptionOn: aStream

	bytes
		do: [ :each |
				each
					printOn: aStream
					base: 16
					length: 2
					padded: true ]
		separatedBy: [ aStream space ]