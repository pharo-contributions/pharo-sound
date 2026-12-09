initialization
initialize

	super initialize.
	inputs := IdentitySet new.
	mutex := Mutex new.
	queue := SharedQueue new.
	interval := 1