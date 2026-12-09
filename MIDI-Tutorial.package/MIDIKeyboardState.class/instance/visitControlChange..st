visiting
visitControlChange: aMessage

	(aMessage isAllNotesOff or: [ aMessage isAllSoundOff ]) ifTrue: [ self allNotesOff: aMessage channel ]