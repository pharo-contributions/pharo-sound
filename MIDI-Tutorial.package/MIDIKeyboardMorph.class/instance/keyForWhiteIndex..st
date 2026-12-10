geometry
keyForWhiteIndex: anIndex
	"anIndex counts white keys from 0"

	^ lowestKey + (anIndex // 7 * 12) + (#( 0 2 4 5 7 9 11 ) at: anIndex \\ 7 + 1)