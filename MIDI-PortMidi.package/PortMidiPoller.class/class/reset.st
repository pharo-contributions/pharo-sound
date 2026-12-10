accessing
reset

	<script>
	current ifNotNil: [ :poller | poller stop ].
	current := nil