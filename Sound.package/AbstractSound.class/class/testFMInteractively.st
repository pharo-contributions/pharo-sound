examples
testFMInteractively
	"Experiment with different settings of the FM modulation and multiplier settings interactively by moving the mouse. The top-left corner of the world is 0 for both parameters. Stop when the mouse is pressed."
	"AbstractSound testFMInteractively"

	| s world hand mousePt lastVal mod ratio statusMorph |
	s := FMSound pitch: 440.0 duration: 200.0 loudness: 0.2.
	world := self currentWorld.
	hand := world activeHand.
	statusMorph := StringMorph contents: ''.
	statusMorph position: 10 @ 10.
	world addMorph: statusMorph.

	SoundPlayer playSound: s.
	lastVal := nil.
	[
		[ world doOneCycleNow. hand anyButtonPressed ] whileFalse: [
			mousePt := hand position.
			mousePt ~= lastVal ifTrue: [
				mod := mousePt x asFloat / 20.0.
				ratio := mousePt y asFloat / 20.0.
				s modulation: mod ratio: ratio.
				lastVal := mousePt.
				statusMorph contents: 'mod: ', mod printString, '  ratio: ', ratio printString ] ] ]
		ensure: [
			statusMorph delete.
			SoundPlayer stopPlayingAll ]
