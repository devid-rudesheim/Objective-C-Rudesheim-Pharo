Class {
	#name : 'ClassObjectiveCRudesheim',
	#superclass : 'Object',
	#instVars : [
		'interface'
	],
	#category : 'Rudesheim-Objective-C-Private-Object',
	#package : 'Rudesheim-Objective-C-Private',
	#tag : 'Object'
}

{ #category : 'instance creation' }
ClassObjectiveCRudesheim class >> fromAddress: aClassAddressExternalAddress [
	aClassAddressExternalAddress isNull
		ifTrue:
		[
			^ Rudesheim ObjectiveC Error NilReturn signal.
		].

	^ self
		named:
		(
			Rudesheim ObjectiveC Library uniqueInstance
				nameOfClass:	aClassAddressExternalAddress
		).
]

{ #category : 'instance creation' }
ClassObjectiveCRudesheim class >> named: anObjectiveCClassNameString [
	^ self new
		interface:
		(
			Rudesheim ObjectiveC Object
				interfaceNamed:	anObjectiveCClassNameString
		);
		yourself.
]

{ #category : 'accessing' }
ClassObjectiveCRudesheim >> address [
	^ self interface objectiveCClass.
]

{ #category : 'reflective operations' }
ClassObjectiveCRudesheim >> doesNotUnderstand: aMessageMessage [
	^ self
		sendObjectiveCSelector:	aMessageMessage selector
		arguments:	aMessageMessage arguments.
]

{ #category : 'accessing' }
ClassObjectiveCRudesheim >> interface [
	^ interface.
]

{ #category : 'accessing' }
ClassObjectiveCRudesheim >> interface: anInterfaceObjectObjectiveCRudesheim [
	interface := anInterfaceObjectObjectiveCRudesheim assertNotNilRudesheim.
]

{ #category : 'printing' }
ClassObjectiveCRudesheim >> printOn: aStreamStream [
	super
		printOn:	aStreamStream.

	aStreamStream
		nextPut:	$(;
		nextPutAll:	self interface objectiveCClassName;
		nextPut:	$).
]

{ #category : 'sending' }
ClassObjectiveCRudesheim >> sendObjectiveCSelector: aSelectorSymbol
arguments: anArgumentsArray [
	^
	(
		self interface
			classSignatureOf:	aSelectorSymbol
	)
		sendTo:	self
		arguments:	anArgumentsArray.
]
