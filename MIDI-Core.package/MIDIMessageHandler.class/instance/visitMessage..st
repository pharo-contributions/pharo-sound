visiting
visitMessage: aMessage

	^ (aMessage class withAllSuperclasses detect: [ :each | handlers includesKey: each ] ifNone: [ ^ nil ]) in: [ :key |
		  (handlers at: key) cull: aMessage ]