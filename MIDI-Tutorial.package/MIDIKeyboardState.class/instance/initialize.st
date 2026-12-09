initialization
initialize

	super initialize.
	keysDown := (1 to: 16) collect: [ :each | Set new ].
	announcer := Announcer new