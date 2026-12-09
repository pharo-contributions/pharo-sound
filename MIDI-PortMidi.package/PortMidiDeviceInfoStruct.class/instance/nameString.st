accessing
nameString

	^ (handle pointerAt: OFFSET_NAME) utf8StringFromCString