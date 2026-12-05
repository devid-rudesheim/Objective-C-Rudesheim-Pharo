Class {
	#name : 'ObjectTypeObjectiveCRudesheim',
	#superclass : 'DerivedTypeObjectiveCRudesheim',
	#category : 'Rudesheim-Objective-C-Private-Type',
	#package : 'Rudesheim-Objective-C-Private',
	#tag : 'Type'
}

{ #category : 'accessing' }
ObjectTypeObjectiveCRudesheim class >> basicType [
	^ TFBasicType pointer.
]

{ #category : 'definitions' }
ObjectTypeObjectiveCRudesheim class >> encodingCharacters [
	^
	{
		$@
	}.
]

{ #category : 'unmarshalling' }
ObjectTypeObjectiveCRudesheim class >> marshallFromPrimitive: aRawObject [
	^ Rudesheim ObjectiveC Object
		fromAddress:	aRawObject.
]

{ #category : 'marshalling' }
ObjectTypeObjectiveCRudesheim class >> marshallToPrimitive: aValueObject [
	aValueObject isString
		ifTrue:
		[
			^
			(
				Rudesheim ObjectiveC Object
					stringFrom:	aValueObject
			) address.
		].

	^ self
		addressOf:	aValueObject.
]

{ #category : 'accessing' }
ObjectTypeObjectiveCRudesheim class >> typeName [
	^ 'object'.
]
