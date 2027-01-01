"
Base of the Objective-C specific FFI types. The class side holds the behaviour; the instance side is the interface the FFI calls and only delegates to the class side. Instances are shared through #uniqueInstance.
"
Class {
	#name : 'DerivedTypeObjectiveCRudesheim',
	#superclass : 'TFDerivedType',
	#classInstVars : [
		'uniqueInstance'
	],
	#category : 'Rudesheim-Objective-C-Private-Type',
	#package : 'Rudesheim-Objective-C-Private',
	#tag : 'Type'
}

{ #category : 'marshalling' }
DerivedTypeObjectiveCRudesheim class >> addressOf: aValueObject [
	aValueObject isNil
		ifTrue:
		[
			^ ExternalAddress null.
		].

	(
		aValueObject
			isKindOf:	ExternalAddress
	)
		ifTrue:
		[
			^ aValueObject.
		].

	(
		aValueObject
			respondsTo:	#address
	)
		ifTrue:
		[
			^ aValueObject address.
		].

	^ self
		signalMarshalErrorFor:	aValueObject.
]

{ #category : 'unmarshalling' }
DerivedTypeObjectiveCRudesheim class >> assertNotNull: anAddressExternalAddress [
	anAddressExternalAddress isNull
		ifTrue:
		[
			^ Rudesheim ObjectiveC Error NilReturn signal.
		].

	^ anAddressExternalAddress.
]

{ #category : 'accessing' }
DerivedTypeObjectiveCRudesheim class >> basicType [
	^ self subclassResponsibility.
]

{ #category : 'accessing' }
DerivedTypeObjectiveCRudesheim class >> defaultUniqueInstance [
	^ self new.
]

{ #category : 'definitions' }
DerivedTypeObjectiveCRudesheim class >> definesEncodingCharacter: anEncodingCharacter [
	^ self encodingCharacters
		includes:	anEncodingCharacter.
]

{ #category : 'definitions' }
DerivedTypeObjectiveCRudesheim class >> encodingCharacters [
	^ self subclassResponsibility.
]

{ #category : 'releasing' }
DerivedTypeObjectiveCRudesheim class >> freeValueIfNeeded: aRawObject [
	^ self.
]

{ #category : 'unmarshalling' }
DerivedTypeObjectiveCRudesheim class >> marshallFromPrimitive: aRawObject [
	^ aRawObject.
]

{ #category : 'marshalling' }
DerivedTypeObjectiveCRudesheim class >> marshallToPrimitive: aValueObject [
	^ self subclassResponsibility.
]

{ #category : 'marshalling' }
DerivedTypeObjectiveCRudesheim class >> signalMarshalErrorFor: aValueObject [
	^
	(
		Rudesheim ObjectiveC Error Marshal
			expected:	self typeName
			badValue:	aValueObject
	) signal.
]

{ #category : 'accessing' }
DerivedTypeObjectiveCRudesheim class >> typeName [
	^ self subclassResponsibility.
]

{ #category : 'accessing' }
DerivedTypeObjectiveCRudesheim class >> uniqueInstance [
	^ uniqueInstance
		ifNil:
		[
			uniqueInstance := self defaultUniqueInstance assertNotNilRudesheim.
		].
]

{ #category : 'accessing' }
DerivedTypeObjectiveCRudesheim >> basicType [
	^ self class basicType.
]

{ #category : 'freeing' }
DerivedTypeObjectiveCRudesheim >> freeValueIfNeeded: aRawObject [
	^ self class
		freeValueIfNeeded:	aRawObject.
]

{ #category : 'marshalling' }
DerivedTypeObjectiveCRudesheim >> marshallFromPrimitive: aRawObject [
	^ self class
		marshallFromPrimitive:	aRawObject.
]

{ #category : 'marshalling' }
DerivedTypeObjectiveCRudesheim >> marshallToPrimitive: aValueObject [
	^ self class
		marshallToPrimitive:	aValueObject.
]

{ #category : 'accessing' }
DerivedTypeObjectiveCRudesheim >> typeName [
	^ self class typeName.
]
