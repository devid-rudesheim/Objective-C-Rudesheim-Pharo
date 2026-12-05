Class {
	#name : 'BooleanTypeObjectiveCRudesheim',
	#superclass : 'DerivedTypeObjectiveCRudesheim',
	#category : 'Rudesheim-Objective-C-Private-Type',
	#package : 'Rudesheim-Objective-C-Private',
	#tag : 'Type'
}

{ #category : 'accessing' }
BooleanTypeObjectiveCRudesheim class >> basicType [
	^ TFBasicType uint8.
]

{ #category : 'definitions' }
BooleanTypeObjectiveCRudesheim class >> encodingCharacters [
	^
	{
		$B
	}.
]

{ #category : 'unmarshalling' }
BooleanTypeObjectiveCRudesheim class >> marshallFromPrimitive: aRawObject [
	^ aRawObject ~= 0.
]

{ #category : 'marshalling' }
BooleanTypeObjectiveCRudesheim class >> marshallToPrimitive: aValueObject [
	(
		aValueObject
			isKindOf:	Boolean
	)
		ifTrue:
		[
			^ aValueObject asBit.
		].

	^ self
		signalMarshalErrorFor:	aValueObject.
]

{ #category : 'accessing' }
BooleanTypeObjectiveCRudesheim class >> typeName [
	^ 'boolean'.
]
