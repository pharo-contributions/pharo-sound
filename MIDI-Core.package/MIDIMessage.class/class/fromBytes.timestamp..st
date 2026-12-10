instance creation
fromBytes: aByteArray timestamp: aNumber

	^ (((self classForStatus: aByteArray first) classForBytes: aByteArray) bytes: aByteArray)
		  timestamp: aNumber;
		  yourself