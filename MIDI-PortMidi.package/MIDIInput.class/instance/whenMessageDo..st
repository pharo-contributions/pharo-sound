subscribing
whenMessageDo: aBlock
	"aBlock, a MIDIMessageHandler or a MIDIMessageVisitor receives each message; its errors are reported, not propagated. aBlock is the subscriber for #unsubscribe:"

	^ announcer
		  when: MIDIMessageReceived
		  do: [ :announcement |
				  [ aBlock value: announcement message ]
					  on: Error
					  do: [ :error | PortMidiPoller current handlerFailed: error ] ]
		  for: aBlock