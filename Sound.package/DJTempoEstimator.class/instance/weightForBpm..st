compute
weightForBpm: aBpm
	"Log-normal prior. Without it, 174 reads as 87 about as often as not."

	| octaves |
	octaves := (aBpm / 120) log: 2.
	^ ((octaves / self octaveSigma) squared / 2) negated exp