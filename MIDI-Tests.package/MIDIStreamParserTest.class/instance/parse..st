helpers
parse: aByteArray

	parser parse: aByteArray at: 0.
	^ messages collect: [ :each | each bytes ]