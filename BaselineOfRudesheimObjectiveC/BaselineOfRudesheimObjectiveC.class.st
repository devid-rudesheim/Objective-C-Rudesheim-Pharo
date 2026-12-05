Class {
	#name : 'BaselineOfRudesheimObjectiveC',
	#superclass : 'BaselineOf',
	#category : 'BaselineOfRudesheimObjectiveC',
	#package : 'BaselineOfRudesheimObjectiveC'
}

{ #category : 'baselines' }
BaselineOfRudesheimObjectiveC >> baseline: spec [
	<baseline>

	spec
		for:	#common
		do:
		[
			spec
				baseline:	'RudesheimKernel'
				with:
				[
					spec
						repository:	'github://devid-rudesheim/Kernel-Rudesheim-Pharo:develop'.
				];
				package:	'Rudesheim-Objective-C-Private'
				with:
				[
					spec
						requires:	#( 'RudesheimKernel' ).
				];
				package:	'Rudesheim-Objective-C'
				with:
				[
					spec
						requires:	#( 'Rudesheim-Objective-C-Private' ).
				];
				package:	'Rudesheim-Objective-C-Private-Tests'
				with:
				[
					spec
						requires:	#( 'Rudesheim-Objective-C' ).
				];
				group:	#core
				with:	#( 'Rudesheim-Objective-C-Private' 'Rudesheim-Objective-C' );
				group:	#tests
				with:	#( 'Rudesheim-Objective-C-Private-Tests' );
				group:	#default
				with:	#( #core ).
		].
]
