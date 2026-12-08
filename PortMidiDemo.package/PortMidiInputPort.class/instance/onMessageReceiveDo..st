api
onMessageReceiveDo: aBlock
	"Deprecated: use MIDIInput>>whenMessageDo:. aBlock receives the message bytes"

	self ensureOpen.
	port whenMessageDo: [ :message | aBlock value: message bytes ]