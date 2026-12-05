parsing
parseDATA: aStream size: chunkSize into: info

	
		| bytesPerSample |
		bytesPerSample := info bitsPerSample + 7 // 8.
		info dataOffset: aStream position.
		info dataSize: chunkSize.
		info lengthInSamples:
			chunkSize // (bytesPerSample * info numChannels).
		aStream skip: chunkSize "skip audio data — we read metadata only" 