utilities
repositoryDirectory
	"Answer the root of the checkout this baseline was loaded from, or nil.
	Loading through Iceberg registers an IceRepository; loading from a filetree:// URL (as smalltalkCI does) only leaves an MCFileTreeRepository."

	| packageName |
	packageName := self class package name.
	IceRepository registry
		detect: [ :each | each includesPackageNamed: packageName ]
		ifFound: [ :repository | repository location ifNotNil: [ :location | ^ location asFileReference ] ].
	(MCWorkingCopy hasPackageNamed: packageName) ifFalse: [ ^ nil ].
	(MCWorkingCopy forPackageNamed: packageName) repositoryGroup repositories
		detect: [ :each | each isKindOf: MCFileTreeRepository ]
		ifFound: [ :repository | ^ repository directory asFileReference ].
	^ nil