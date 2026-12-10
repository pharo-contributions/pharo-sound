accessing - platform
findLibrary: aName in: aLibraryFinderClass
	"Answer the full path of aName when aLibraryFinderClass finds it next to the image (where BaselineOfPharoSound copies it), next to the VM or in the usual system places.
	Otherwise answer the bare name and let the operating system's loader search for it.
	A bare name alone only works when the VM's working directory is the image directory, which is not the case on CI."

	^ [ aLibraryFinderClass findLibrary: aName ]
		  on: Error
		  do: [ aName ]