helpers
channelDescription 

"stereo or mono"
    numChannels = 1 ifTrue: [ ^'Mono' ].
    numChannels = 2 ifTrue: [ ^'Stereo' ].
    ^numChannels printString 