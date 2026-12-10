compute
scoresFrom: minLag to: maxLag
	"Autocorrelation at each lag, tilted by the tempo prior."

	^ (minLag to: maxLag) collect: [ :lag | (self autocorrelationAt: lag) * (self weightForBpm: (self bpmForLag: lag)) ]