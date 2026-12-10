accessing
testOnFileReadsWav
	"End to end: a generated WAV of clicks at 120 BPM."

	| file estimator |
	file := FileLocator temp asFileReference / 'dj-tempo-clicks.wav'.
	file binaryWriteStreamDo: [ :stream |
		self writeWav: (DJTestSignals clickTrainAt: 120 seconds: 20 rate: 44100) rate: 44100 on: stream ].
	[
		estimator := DJTempoEstimator onFile: file.
		self assertBpmOf: estimator isNear: 120 ] ensure: [ file ensureDelete ]