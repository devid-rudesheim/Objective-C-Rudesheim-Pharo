Class {
	#name : 'ObjectObjectiveCRudesheim',
	#superclass : 'Object',
	#traits : 'TShouldntNewRudesheim',
	#classTraits : 'TShouldntNewRudesheim classTrait',
	#instVars : [
		'address'
	],
	#classInstVars : [
		'objectiveCClassName',
		'instanceSignatures',
		'classSignatures'
	],
	#category : 'Rudesheim-Objective-C-Private-Object',
	#package : 'Rudesheim-Objective-C-Private',
	#tag : 'Object'
}

{ #category : 'generation' }
ObjectObjectiveCRudesheim class >> argumentNamesFor: aSignatureSignatureObjectiveCRudesheim [
	^
	(
		1
			to:	aSignatureSignatureObjectiveCRudesheim arity
	)
		collect:
		[ :each |
			'anArgument' , each printString.
		].
]

{ #category : 'signatures' }
ObjectObjectiveCRudesheim class >> classSignatureOf: aSelectorSymbol [
	^ self classSignatures
		at:	aSelectorSymbol
		ifAbsentPut:
		[
			self
				newClassSignatureOf:	aSelectorSymbol.
		].
]

{ #category : 'accessing' }
ObjectObjectiveCRudesheim class >> classSignatures [
	^ classSignatures
		ifNil:
		[
			classSignatures := self defaultClassSignatures assertNotNilRudesheim.
		].
]

{ #category : 'defaults' }
ObjectObjectiveCRudesheim class >> defaultClassSignatures [
	^ Dictionary new.
]

{ #category : 'defaults' }
ObjectObjectiveCRudesheim class >> defaultInstanceSignatures [
	^ Dictionary new.
]

{ #category : 'defaults' }
ObjectObjectiveCRudesheim class >> defaultObjectiveCClassName [
	^ 'NSObject'.
]

{ #category : 'instance creation' }
ObjectObjectiveCRudesheim class >> fromAddress: anAddressExternalAddress [
	anAddressExternalAddress isNull
		ifTrue:
		[
			^ Rudesheim ObjectiveC Error NilReturn signal.
		].

	^
	(
		self
			interfaceOfObject:	anAddressExternalAddress
	) basicNew
		address:	anAddressExternalAddress;
		yourself.
]

{ #category : 'generation' }
ObjectObjectiveCRudesheim class >> installInstanceMethodFor: aSignatureSignatureObjectiveCRudesheim [
	self
		compile:
		(
			self
				methodSourceFor:	aSignatureSignatureObjectiveCRudesheim
				sendSelector:	'sendObjectiveCSelector:'
		)
		classified:	'objective-c'.
]

{ #category : 'signatures' }
ObjectObjectiveCRudesheim class >> instanceSignatureOf: aSelectorSymbol [
	^ self instanceSignatures
		at:	aSelectorSymbol
		ifAbsentPut:
		[
			self
				newInstanceSignatureOf:	aSelectorSymbol.
		].
]

{ #category : 'accessing' }
ObjectObjectiveCRudesheim class >> instanceSignatures [
	^ instanceSignatures
		ifNil:
		[
			instanceSignatures := self defaultInstanceSignatures assertNotNilRudesheim.
		].
]

{ #category : 'interfaces' }
ObjectObjectiveCRudesheim class >> interfaceNameFor: anObjectiveCClassNameString [
	|
		trimmed
	|

	trimmed :=
		anObjectiveCClassNameString
			trimLeft:
			[ :each |
				each = $_.
			].

	^ ( trimmed first asUppercase asString , trimmed allButFirst , 'ObjectiveCRudesheim' ) asSymbol.
]

{ #category : 'interfaces' }
ObjectObjectiveCRudesheim class >> interfaceNamed: anObjectiveCClassNameString [
	^ Smalltalk
		at:
		(
			self
				interfaceNameFor:	anObjectiveCClassNameString
		)
		ifAbsent:
		[
			self
				newInterfaceNamed:	anObjectiveCClassNameString.
		].
]

{ #category : 'interfaces' }
ObjectObjectiveCRudesheim class >> interfaceOfObject: anObjectAddress [
	|
		library
	|

	library := Rudesheim ObjectiveC Library uniqueInstance.

	^ self
		interfaceNamed:
		(
			library
				nameOfClass:
				(
					library
						classOf:	anObjectAddress
				)
		).
]

{ #category : 'generation' }
ObjectObjectiveCRudesheim class >> methodHeaderFor: aSignatureSignatureObjectiveCRudesheim [
	|
		selector
	|

	selector := aSignatureSignatureObjectiveCRudesheim selector.

	selector numArgs = 0
		ifTrue:
		[
			^ selector asString.
		].

	^
	(
		selector keywords
			with:
			(
				self
					argumentNamesFor:	aSignatureSignatureObjectiveCRudesheim
			)
			collect:
			[ :keyword :name |
				keyword , ' ' , name.
			]
	)
		joinUsing:	' '.
]

{ #category : 'generation' }
ObjectObjectiveCRudesheim class >> methodSourceFor: aSignatureSignatureObjectiveCRudesheim
sendSelector: aSendSelectorString [
	^
	(
		self
			methodHeaderFor:	aSignatureSignatureObjectiveCRudesheim
	) , String cr , String tab , '^ self ' , aSendSelectorString , ' ' , aSignatureSignatureObjectiveCRudesheim selector storeString , ' arguments: { ' ,
	(
		(
			self
				argumentNamesFor:	aSignatureSignatureObjectiveCRudesheim
		)
			joinUsing:	'. '
	) , ' }'.
]

{ #category : 'signatures' }
ObjectObjectiveCRudesheim class >> newClassSignatureOf: aSelectorSymbol [
	|
		library
	|

	library := Rudesheim ObjectiveC Library uniqueInstance.

	^ self
		signatureOf:	aSelectorSymbol
		method:
		(
			library
				classMethodOf:	self objectiveCClass
				selector:
				(
					library
						registerSelector:	aSelectorSymbol asString
				)
		).
]

{ #category : 'signatures' }
ObjectObjectiveCRudesheim class >> newInstanceSignatureOf: aSelectorSymbol [
	|
		library
	|

	library := Rudesheim ObjectiveC Library uniqueInstance.

	^ self
		signatureOf:	aSelectorSymbol
		method:
		(
			library
				instanceMethodOf:	self objectiveCClass
				selector:
				(
					library
						registerSelector:	aSelectorSymbol asString
				)
		).
]

{ #category : 'interfaces' }
ObjectObjectiveCRudesheim class >> newInterfaceNamed: anObjectiveCClassNameString [
	|
		bridge
		library
		classAddress
		interface
	|

	bridge := Rudesheim ObjectiveC.
	library := bridge Library uniqueInstance.

	classAddress :=
		library
			lookupClass:	anObjectiveCClassNameString.

	classAddress isNull
		ifTrue:
		[
			^
			(
				bridge Error UnknownClass
					className:	anObjectiveCClassNameString
			) signal.
		].

	interface :=
	(
		(
			self
				parentInterfaceOf:
				(
					library
						superclassOf:	classAddress
				)
		) <<
		(
			self
				interfaceNameFor:	anObjectiveCClassNameString
		)
	)
		tag:	'Generated';
		package:	'Rudesheim-Objective-C-Generated';
		install.

	interface
		objectiveCClassName:	anObjectiveCClassNameString.

	^ interface.
]

{ #category : 'accessing' }
ObjectObjectiveCRudesheim class >> objectiveCClass [
	^ Rudesheim ObjectiveC Library uniqueInstance
		lookupClass:	self objectiveCClassName.
]

{ #category : 'accessing' }
ObjectObjectiveCRudesheim class >> objectiveCClassName [
	^ objectiveCClassName
		ifNil:
		[
			objectiveCClassName := self defaultObjectiveCClassName assertNotNilRudesheim.
		].
]

{ #category : 'accessing' }
ObjectObjectiveCRudesheim class >> objectiveCClassName: anObjectiveCClassNameString [
	objectiveCClassName := anObjectiveCClassNameString assertNotNilRudesheim.
]

{ #category : 'interfaces' }
ObjectObjectiveCRudesheim class >> parentInterfaceOf: aSuperclassAddress [
	|
		bridge
	|

	bridge := Rudesheim ObjectiveC.

	aSuperclassAddress isNull
		ifTrue:
		[
			^ bridge Object.
		].

	^ self
		interfaceNamed:
		(
			bridge Library uniqueInstance
				nameOfClass:	aSuperclassAddress
		).
]

{ #category : 'signatures' }
ObjectObjectiveCRudesheim class >> signatureOf: aSelectorSymbol
method: aMethodAddress [
	|
		bridge
	|

	bridge := Rudesheim ObjectiveC.

	aMethodAddress isNull
		ifTrue:
		[
			^
			(
				bridge Error UnknownSelector
					selector:	aSelectorSymbol
					className:	self objectiveCClassName
			) signal.
		].

	^ bridge Signature
		selector:	aSelectorSymbol
		encoding:
		(
			bridge Library uniqueInstance
				typeEncodingOf:	aMethodAddress
		).
]

{ #category : 'instance creation' }
ObjectObjectiveCRudesheim class >> stringFrom: aStringString [
	^
	(
		Rudesheim ObjectiveC Class
			named:	'NSString'
	)
		stringWithUTF8String:	aStringString asString.
]

{ #category : 'accessing' }
ObjectObjectiveCRudesheim >> address [
	^ address.
]

{ #category : 'accessing' }
ObjectObjectiveCRudesheim >> address: anAddressExternalAddress [
	address := anAddressExternalAddress assertNotNilRudesheim.
]

{ #category : 'reflective operations' }
ObjectObjectiveCRudesheim >> doesNotUnderstand: aMessageMessage [
	self class
		installInstanceMethodFor:
		(
			self class
				instanceSignatureOf:	aMessageMessage selector
		).

	^ aMessageMessage
		sendTo:	self.
]

{ #category : 'printing' }
ObjectObjectiveCRudesheim >> printOn: aStreamStream [
	super
		printOn:	aStreamStream.

	aStreamStream
		nextPut:	$(;
		print:	self address;
		nextPut:	$).
]

{ #category : 'sending' }
ObjectObjectiveCRudesheim >> sendObjectiveCSelector: aSelectorSymbol
arguments: anArgumentsArray [
	^
	(
		self class
			instanceSignatureOf:	aSelectorSymbol
	)
		sendTo:	self
		arguments:	anArgumentsArray.
]
