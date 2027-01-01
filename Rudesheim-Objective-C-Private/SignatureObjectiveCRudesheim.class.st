Class {
	#name : 'SignatureObjectiveCRudesheim',
	#superclass : 'Object',
	#instVars : [
		'selector',
		'returnType',
		'receiverType',
		'commandType',
		'argumentTypes',
		'function',
		'session'
	],
	#category : 'Rudesheim-Objective-C-Private-Signature',
	#package : 'Rudesheim-Objective-C-Private',
	#tag : 'Signature'
}

{ #category : 'instance creation' }
SignatureObjectiveCRudesheim class >> selector: aSelectorSymbol
encoding: anEncodingString [
	|
		types
	|

	types :=
		Rudesheim ObjectiveC Parser
			parse:	anEncodingString.

	^ self new
		selector:	aSelectorSymbol;
		returnType:	types first;
		receiverType:
		(
			types
				at:	2
		);
		commandType:
		(
			types
				at:	3
		);
		argumentTypes:
		(
			types
				allButFirst:	3
		) asArray;
		yourself.
]

{ #category : 'accessing' }
SignatureObjectiveCRudesheim >> argumentTypes [
	^ argumentTypes.
]

{ #category : 'accessing' }
SignatureObjectiveCRudesheim >> argumentTypes: anArgumentTypesArray [
	argumentTypes := anArgumentTypesArray assertNotNilRudesheim.
]

{ #category : 'accessing' }
SignatureObjectiveCRudesheim >> arity [
	^ self argumentTypes size.
]

{ #category : 'sending' }
SignatureObjectiveCRudesheim >> checkArity: anArgumentsArray [
	anArgumentsArray size = self arity
		ifTrue:
		[
			^ self.
		].

	^
	(
		Rudesheim ObjectiveC Error Arity
			selector:	self selector
			expected:	self arity
			actual:	anArgumentsArray size
	) signal.
]

{ #category : 'accessing' }
SignatureObjectiveCRudesheim >> commandType [
	^ commandType.
]

{ #category : 'accessing' }
SignatureObjectiveCRudesheim >> commandType: aCommandTypeTypeObjectiveCRudesheim [
	commandType := aCommandTypeTypeObjectiveCRudesheim assertNotNilRudesheim.
]

{ #category : 'defaults' }
SignatureObjectiveCRudesheim >> defaultFunction [
	^ TFExternalFunction
		name:	'objc_msgSend'
		moduleName:	Rudesheim ObjectiveC Library uniqueInstance macLibraryName
		parameterTypes:	self parameterTypes
		returnType:	self returnType.
]

{ #category : 'accessing' }
SignatureObjectiveCRudesheim >> function [
	self session == Smalltalk session
		ifFalse:
		[
			self resetFunction.
		].

	^ function.
]

{ #category : 'accessing' }
SignatureObjectiveCRudesheim >> function: aFunctionTFExternalFunction [
	function := aFunctionTFExternalFunction assertNotNilRudesheim.
]

{ #category : 'sending' }
SignatureObjectiveCRudesheim >> marshalArgument: aValueObject
type: aTypeTypeObjectiveCRudesheim
index: anIndexInteger [
	^
	[
		aTypeTypeObjectiveCRudesheim
			marshallToPrimitive:	aValueObject.
	]
		on:	Rudesheim ObjectiveC Error Marshal
		do:
		[ :error |
			error
				selector:	self selector;
				argumentIndex:	anIndexInteger;
				pass.
		].
]

{ #category : 'sending' }
SignatureObjectiveCRudesheim >> marshalArguments: anArgumentsArray [
	self
		checkArity:	anArgumentsArray.

	^ self argumentTypes
		withIndexCollect:
		[ :each :index |
			self
				marshalArgument:
				(
					anArgumentsArray
						at:	index
				)
				type:	each
				index:	index.
		].
]

{ #category : 'accessing' }
SignatureObjectiveCRudesheim >> parameterTypes [
	^
	{
		self receiverType.
		self commandType
	} , self argumentTypes.
]

{ #category : 'accessing' }
SignatureObjectiveCRudesheim >> receiverType [
	^ receiverType.
]

{ #category : 'accessing' }
SignatureObjectiveCRudesheim >> receiverType: aReceiverTypeTypeObjectiveCRudesheim [
	receiverType := aReceiverTypeTypeObjectiveCRudesheim assertNotNilRudesheim.
]

{ #category : 'sending' }
SignatureObjectiveCRudesheim >> release: aMarshalledArray [
	self argumentTypes
		with:	aMarshalledArray
		do:
		[ :type :raw |
			type
				freeValueIfNeeded:	raw.
		].
]

{ #category : 'function' }
SignatureObjectiveCRudesheim >> resetFunction [
	self
		session:	Smalltalk session.

	self
		function:	self defaultFunction.
]

{ #category : 'accessing' }
SignatureObjectiveCRudesheim >> returnType [
	^ returnType.
]

{ #category : 'accessing' }
SignatureObjectiveCRudesheim >> returnType: aReturnTypeTypeObjectiveCRudesheim [
	returnType := aReturnTypeTypeObjectiveCRudesheim assertNotNilRudesheim.
]

{ #category : 'accessing' }
SignatureObjectiveCRudesheim >> selector [
	^ selector.
]

{ #category : 'accessing' }
SignatureObjectiveCRudesheim >> selector: aSelectorSymbol [
	selector := aSelectorSymbol assertNotNilRudesheim.
]

{ #category : 'sending' }
SignatureObjectiveCRudesheim >> sendTo: aReceiverObject
arguments: anArgumentsArray [
	|
		marshalled
		raw
	|

	marshalled :=
		self
			marshalArguments:	anArgumentsArray.

	raw :=
	[
		[
			TFSameThreadRunner uniqueInstance
				invokeFunction:	self function
				withArguments:
				{
					self receiverType
						marshallToPrimitive:	aReceiverObject.
					self commandType
						marshallToPrimitive:	self selector
				} , marshalled.
		]
			on:	PrimitiveFailed
			do:
			[ :error |
				(
					Rudesheim ObjectiveC Error ArgumentsRejected
						selector:	self selector
						arguments:	anArgumentsArray
						typeNames:
						(
							self argumentTypes
								collect:
								[ :each |
									each typeName.
								]
						)
				) signal.
			].
	]
		ensure:
		[
			self
				release:	marshalled.
		].

	self returnType isVoid
		ifTrue:
		[
			^ aReceiverObject.
		].

	^
	[
		self returnType
			marshallFromPrimitive:	raw.
	]
		on:	Rudesheim ObjectiveC Error NilReturn
		do:
		[ :error |
			error
				selector:	self selector;
				pass.
		].
]

{ #category : 'accessing' }
SignatureObjectiveCRudesheim >> session [
	^ session.
]

{ #category : 'accessing' }
SignatureObjectiveCRudesheim >> session: aSessionObject [
	session := aSessionObject assertNotNilRudesheim.
]
