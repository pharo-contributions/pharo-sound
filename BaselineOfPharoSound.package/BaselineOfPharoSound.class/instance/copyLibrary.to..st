utilities
copyLibrary: source to: directory

	| target |
	source exists ifFalse: [ ^ self warnCopyFailed: source fullName , ' not found' ].
	target := directory / source basename.
	(target exists and: [ target size = source size ]) ifTrue: [
			('PortMidi library already present at ' , target fullName) traceCr.
			^ self ].
	[ "Delete before copying: overwriting a library the VM has already mapped would crash it."
		target ensureDelete.
		source copyTo: target.
		('Copied PortMidi library to ' , target fullName) traceCr ]
		on: Error
		do: [ :error | self warnCopyFailed: error messageText ]