Class {
	#name : 'TypeObjectiveCRudesheim',
	#superclass : 'Object',
	#instVars : [
		'encoding',
		'basicTypeName'
	],
	#category : 'Rudesheim-Objective-C-Private-Type',
	#package : 'Rudesheim-Objective-C-Private',
	#tag : 'Type'
}

{ #category : 'instance creation' }
TypeObjectiveCRudesheim class >> definesEncodingCharacter: anEncodingCharacter [
	^ self definitions
		anySatisfy:
		[ :each |
			each first = anEncodingCharacter.
		].
]

{ #category : 'instance creation' }
TypeObjectiveCRudesheim class >> definitions [
	^ self subclassResponsibility.
]

{ #category : 'instance creation' }
TypeObjectiveCRudesheim class >> forEncodingCharacter: anEncodingCharacter [
	|
		definition
	|

	definition :=
		self definitions
			detect:
			[ :each |
				each first = anEncodingCharacter.
			].

	^ self new
		encoding:	anEncodingCharacter;
		basicTypeName:	definition second;
		yourself.
]

{ #category : 'instance creation' }
TypeObjectiveCRudesheim class >> fromEncodingCharacter: anEncodingCharacter [
	^ self allSubclasses
		detect:
		[ :each |
			each
				definesEncodingCharacter:	anEncodingCharacter.
		]
		ifFound:
		[ :each |
			each
				forEncodingCharacter:	anEncodingCharacter.
		]
		ifNone:
		[
			(
				Rudesheim ObjectiveC UnsupportedTypeError
					encoding:	anEncodingCharacter
			) signal.
		].
]

{ #category : 'accessing' }
TypeObjectiveCRudesheim >> basicType [
	^ TFBasicType
		perform:	self basicTypeName.
]

{ #category : 'accessing' }
TypeObjectiveCRudesheim >> basicTypeName [
	^ basicTypeName.
]

{ #category : 'accessing' }
TypeObjectiveCRudesheim >> basicTypeName: aBasicTypeNameSymbol [
	basicTypeName := aBasicTypeNameSymbol.
]

{ #category : 'accessing' }
TypeObjectiveCRudesheim >> encoding [
	^ encoding.
]

{ #category : 'accessing' }
TypeObjectiveCRudesheim >> encoding: anEncodingCharacter [
	encoding := anEncodingCharacter.
]

{ #category : 'marshalling' }
TypeObjectiveCRudesheim >> marshal: aValueObject [
	^ aValueObject
		marshalForTypeObjectiveC:	self.
]

{ #category : 'marshalling' }
TypeObjectiveCRudesheim >> marshalAddress: anAddressExternalAddress [
	^ self
		marshalUnsupported:	anAddressExternalAddress.
]

{ #category : 'marshalling' }
TypeObjectiveCRudesheim >> marshalBoolean: aBooleanBoolean [
	^ self
		marshalUnsupported:	aBooleanBoolean.
]

{ #category : 'marshalling' }
TypeObjectiveCRudesheim >> marshalFloat: aFloatFloat [
	^ self
		marshalUnsupported:	aFloatFloat.
]

{ #category : 'marshalling' }
TypeObjectiveCRudesheim >> marshalInteger: anIntegerInteger [
	^ self
		marshalUnsupported:	anIntegerInteger.
]

{ #category : 'marshalling' }
TypeObjectiveCRudesheim >> marshalNil: aNilObject [
	^ self
		marshalUnsupported:	aNilObject.
]

{ #category : 'marshalling' }
TypeObjectiveCRudesheim >> marshalNumber: aNumberNumber [
	^ self
		marshalUnsupported:	aNumberNumber.
]

{ #category : 'marshalling' }
TypeObjectiveCRudesheim >> marshalObject: anObjectObjectObjectiveCRudesheim [
	^ self
		marshalUnsupported:	anObjectObjectObjectiveCRudesheim.
]

{ #category : 'marshalling' }
TypeObjectiveCRudesheim >> marshalString: aStringString [
	^ self
		marshalUnsupported:	aStringString.
]

{ #category : 'marshalling' }
TypeObjectiveCRudesheim >> marshalUnsupported: aValueObject [
	^
	(
		Rudesheim ObjectiveC MarshalError
			type:	self
			badValue:	aValueObject
	) signal.
]

{ #category : 'releasing' }
TypeObjectiveCRudesheim >> release: aRawObject [
	^ self.
]

{ #category : 'unmarshalling' }
TypeObjectiveCRudesheim >> unmarshal: aRawObject
receiver: aReceiverObject [
	^ aRawObject.
]
