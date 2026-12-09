opening
open

	| holder |
	self isOpen ifTrue: [ ^ self ].
	holder := ExternalAddress allocate: Smalltalk wordSize.
	[
		session call: [ :library | self openStreamIn: holder with: library ].
		stream := holder pointerAt: 1 ] ensure: [ holder free ].
	session register: self.
	self opened