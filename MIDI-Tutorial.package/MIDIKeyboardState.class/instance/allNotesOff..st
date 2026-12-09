playing
allNotesOff: aChannel

	(keysDown at: aChannel) copy do: [ :each | self noteOff: each channel: aChannel ]