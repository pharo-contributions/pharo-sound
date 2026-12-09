hooks
openStreamIn: aHolder with: aLibrary

	^ aLibrary
		  openOutput: aHolder
		  device: device id
		  bufferSize: 1024
		  latency: latency