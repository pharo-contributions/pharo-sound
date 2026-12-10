instance creation
open: aDeviceInfo

	^ self new
		  setDevice: aDeviceInfo;
		  open;
		  yourself