instance creation
data: aCollection
	"Wrap aCollection with F0 ... F7"

	^ super data: aCollection asByteArray , #[ 16rF7 ]