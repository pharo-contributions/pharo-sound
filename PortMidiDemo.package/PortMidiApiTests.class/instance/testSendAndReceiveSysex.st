tests
testSendAndReceiveSysex

	| received out in msg |
	out := api outputPortNamed: self outputPortNameThatLoopsBack.
	out open.
	in := api inputPortNamed: self inputPortNameThatLoopsBack.
	in onMessageReceiveDo: [ :bytes | received := bytes ].
	msg := #[ 16rF0 10 11 12 13 14 15 16 17 18 19 20 16rF7 ].
	out sendMessage: msg.
	20 milliSeconds wait. "delivery is queued to a user-priority process"
	self assert: received notNil.
	self assert: received asByteArray equals: msg.
	out close.
	in close