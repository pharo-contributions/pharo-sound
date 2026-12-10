printing
printOn: aStream

	aStream << self class name << '(' << (device ifNil: [ '?' ] ifNotNil: [ :d | d name ]) << ')'