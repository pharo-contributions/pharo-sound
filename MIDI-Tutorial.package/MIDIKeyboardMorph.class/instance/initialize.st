initialization
initialize

	super initialize.
	lowestKey := 48.
	whiteKeyCount := 22.
	channel := 1.
	velocity := 100.
	self
		color: Color white;
		extent: whiteKeyCount * 24 @ 100