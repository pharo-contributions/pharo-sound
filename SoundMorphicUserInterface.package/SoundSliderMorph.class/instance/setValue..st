model access
setValue: newValue
	"Called when the user moves the slider: tell the target."

	self value: newValue.
	(target isNil or: [ actionSelector isNil ]) ifTrue: [ ^ self ].
	target perform: actionSelector withArguments: (arguments copyWith: self scaledValue)