I am a slider that sends my value, scaled between minVal and maxVal, to a target. I replace Squeak's SimpleSliderMorph, which Pharo no longer has.

	SoundSliderMorph new
		target: aRecorder;
		actionSelector: #recordLevel:;
		minVal: 0.0;
		maxVal: 1.0;
		adjustToValue: 0.5.

When arguments are given, the scaled value is passed as the last argument, after them.