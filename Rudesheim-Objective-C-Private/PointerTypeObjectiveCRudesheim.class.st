Class {
	#name : 'PointerTypeObjectiveCRudesheim',
	#superclass : 'DerivedTypeObjectiveCRudesheim',
	#category : 'Rudesheim-Objective-C-Private-Type',
	#package : 'Rudesheim-Objective-C-Private',
	#tag : 'Type'
}

{ #category : 'accessing' }
PointerTypeObjectiveCRudesheim class >> basicType [
	^ TFBasicType pointer.
]

{ #category : 'definitions' }
PointerTypeObjectiveCRudesheim class >> encodingCharacters [
	^
	{
		$^
	}.
]

{ #category : 'marshalling' }
PointerTypeObjectiveCRudesheim class >> marshallToPrimitive: aValueObject [
	^ self
		addressOf:	aValueObject.
]

{ #category : 'accessing' }
PointerTypeObjectiveCRudesheim class >> typeName [
	^ 'pointer'.
]
