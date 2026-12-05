accessing
current
	"Answer the current sound system, creating it if needed."

	^ Current ifNil: [ Current := self new ]