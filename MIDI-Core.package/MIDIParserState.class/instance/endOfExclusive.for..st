parsing
endOfExclusive: aByte for: aParser
	"A stray EOX is system common: it aborts whatever was in progress and clears running status"

	aParser reset