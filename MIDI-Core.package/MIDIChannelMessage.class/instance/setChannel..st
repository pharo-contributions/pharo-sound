private
setChannel: aChannel

	bytes at: 1 put: (self class statusFor: aChannel)