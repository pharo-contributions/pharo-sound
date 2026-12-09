state actions
resume: aByte
	"A data byte with no status: reuse the running status, if any"

	runningStatus ifNil: [ ^ self ].
	self collect: runningStatus.
	self dataByte: aByte