printing
printOn: aStream 
    aStream
        nextPutAll: 'DJAudioFileInfo(';
        nextPutAll: self title;
        nextPutAll: ' | ';
        print: sampleRate;
        nextPutAll: 'Hz ';
        print: bitsPerSample;
        nextPutAll: 'bit ';
        nextPutAll: self channelDescription;
        nextPut: $)
