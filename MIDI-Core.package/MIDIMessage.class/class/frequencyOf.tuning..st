notes
frequencyOf: aKey tuning: aFrequency
	"Frequency in Hz of aKey, aFrequency being the frequency of A4 (key 69)"

	^ aFrequency * (2.0 raisedTo: aKey - 69 / 12.0)