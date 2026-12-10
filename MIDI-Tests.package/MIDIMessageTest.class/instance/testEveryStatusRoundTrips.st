tests
testEveryStatusRoundTrips
	"bytes -> class -> bytes for all 128 status bytes"

	128 to: 255 do: [ :status |
			| bytes message |
			bytes := (ByteArray with: status) , (ByteArray new: (MIDIMessage dataSizeForStatus: status) withAll: 64).
			message := MIDIMessage fromBytes: bytes.
			self assert: message bytes equals: bytes.
			self assert: message class identicalTo: (MIDIMessage classForStatus: status) ]