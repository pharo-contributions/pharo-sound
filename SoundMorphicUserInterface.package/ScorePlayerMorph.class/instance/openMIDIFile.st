initialization
openMIDIFile
	"Open a MIDI score and re-init controls..."
	| score fileName f player |
	self flag: #toFix.
	fileName := UIManager default chooseFileWithSuffixFromList: #('.mid' '.midi')
					withCaption: 'Choose a MIDI file to open' translated.
	(fileName isNil or: [ fileName == #none ])
		ifTrue: [^ self inform: 'No .mid/.midi files found in the Pharo directory' translated].
	f := ReadStream on: fileName asFileReference binaryReadStream upToEnd.
	score := (MIDIFileReader new readMIDIFrom: f) asScore.
	player := ScorePlayer onScore: score.
	self onScorePlayer: player title: fileName