delivering
handlerFailed: anError
	"A subscriber failed: report it and keep delivering"

	lastFailure := anError.
	Transcript crShow: 'MIDI handler failed: ' , anError description