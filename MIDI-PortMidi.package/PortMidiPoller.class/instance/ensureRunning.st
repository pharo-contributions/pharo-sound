running
ensureRunning
	"Restart if either process is gone, whoever terminated it (e.g. SUnit kills processes forked by a test)"

	((self isAlive: pollProcess) and: [ self isAlive: deliveryProcess ]) ifTrue: [ ^ self ].
	self stop.
	pollProcess := [
		               [
			               self pollOnce.
			               (Delay forMilliseconds: interval) wait ] repeat ] forkAt: Processor timingPriority - 1 named: 'PortMidi poller'.
	deliveryProcess := [ [ self deliver: queue next ] repeat ] forkAt: Processor userSchedulingPriority named: 'MIDI delivery'