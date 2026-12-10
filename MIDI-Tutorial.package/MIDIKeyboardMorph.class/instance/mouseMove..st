event handling
mouseMove: anEvent
	"Glissando: sliding onto another key releases the old one and presses the new one"

	| key |
	key := self keyAt: anEvent position.
	key = heldKey ifTrue: [ ^ self ].
	self releaseKey.
	self pressKey: key