I am the sound system of the image: I play named and sampled sounds and beeps through SoundPlayer.

Pharo used to provide my superclass SoundSystem; it no longer exists, so I now also hold the class-side state it provided (the current sound system and the soundEnabled setting).

	BaseSoundSystem current beep.
	BaseSoundSystem soundEnabled: false.