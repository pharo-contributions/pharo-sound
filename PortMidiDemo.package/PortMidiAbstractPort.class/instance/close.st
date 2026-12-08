api
close

	port ifNotNil: [ :p | p close ].
	port := nil