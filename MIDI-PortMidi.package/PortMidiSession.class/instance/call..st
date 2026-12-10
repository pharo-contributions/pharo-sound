calling
call: aBlock
	"Run aBlock with the started library and check its PmError result"

	^ self check: (aBlock value: self ensureStarted library)