notes
noteName: aKey octaveForMiddleC: anInteger

	^ (#( 'C' 'C#' 'D' 'D#' 'E' 'F' 'F#' 'G' 'G#' 'A' 'A#' 'B' ) at: aKey \\ 12 + 1) , (aKey // 12 + anInteger - 5) printString