instance creation
onFile: aFileReferenceOrPath
	"Read a WAV or AIFF file and estimate its tempo. Offline: the whole file is read into memory, about a second per minute of audio.
	(DJTempoEstimator onFile: '/path/track.aiff') bpm"

	| reference audioFormat info samples |
	reference := aFileReferenceOrPath asFileReference.
	audioFormat := DJAudioFormat new formats
		               detect: [ :each | each canHandleFile: reference ]
		               ifNone: [ ^ self error: 'Unsupported: ' , reference basename ].
	info := audioFormat readInfoFrom: reference.
	info ifNil: [ ^ self error: 'Unreadable: ' , reference basename ].
	samples := audioFormat readSamplesFrom: reference info: info.
	^ self on: (DJOnsetEnvelope on: samples rate: info sampleRate)