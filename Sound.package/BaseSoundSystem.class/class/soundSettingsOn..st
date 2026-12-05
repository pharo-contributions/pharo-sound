settings
soundSettingsOn: aBuilder
	<systemsettings>
	(aBuilder setting: #soundEnabled)
		target: self;
		label: 'Sound' translated;
		description: 'Enable or disable sound playback' translated;
		default: true;
		with: [
			(aBuilder setting: #soundQuickStart)
				target: self;
				label: 'Quick start' translated;
				description: 'Attempt to start sounds immediately' translated ]