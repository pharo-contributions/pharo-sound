filtering
channels: aCollection
	"Only receive channel messages on these channels (1-16)"

	channelMask := aCollection inject: 0 into: [ :mask :channel | mask bitOr: (1 bitShift: channel - 1) ].
	self applyFilter