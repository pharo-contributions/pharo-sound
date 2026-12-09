geometry
hasBlackKeyAfter: anIndex
	"C, D, F, G and A have a black key to their right"

	^ (#( 0 1 3 4 5 ) includes: anIndex \\ 7) and: [ anIndex < (whiteKeyCount - 1) ]