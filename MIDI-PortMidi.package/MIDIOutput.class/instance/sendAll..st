sending
sendAll: aCollection

	aCollection do: [ :each | self send: each ]