devices
devices
	"Deleted virtual devices keep their id but have no info: skip them"

	| library |
	library := self ensureStarted library.
	^ (0 to: library countDevices - 1) reject: [ :id | (library deviceInfo: id) isNull ] thenCollect: [ :id | self deviceAt: id ]