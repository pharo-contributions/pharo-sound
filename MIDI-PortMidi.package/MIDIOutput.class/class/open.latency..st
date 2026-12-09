instance creation
open: aDeviceInfo latency: milliseconds

	^ self new
		  setDevice: aDeviceInfo;
		  latency: milliseconds;
		  open;
		  yourself