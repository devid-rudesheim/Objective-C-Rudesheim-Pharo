Class {
	#name : 'StringTypeObjectiveCRudesheim',
	#superclass : 'DerivedTypeObjectiveCRudesheim',
	#category : 'Rudesheim-Objective-C-Private-Type',
	#package : 'Rudesheim-Objective-C-Private',
	#tag : 'Type'
}

{ #category : 'accessing' }
StringTypeObjectiveCRudesheim class >> basicType [
	^ TFBasicType pointer.
]

{ #category : 'definitions' }
StringTypeObjectiveCRudesheim class >> encodingCharacters [
	^
	{
		$*
	}.
]

{ #category : 'releasing' }
StringTypeObjectiveCRudesheim class >> freeValueIfNeeded: aRawObject [
	^ TFDerivedType string
		freeValueIfNeeded:	aRawObject.
]

{ #category : 'unmarshalling' }
StringTypeObjectiveCRudesheim class >> marshallFromPrimitive: aRawObject [
	^
	(
		self
			assertNotNull:	aRawObject
	) utf8StringFromCString.
]

{ #category : 'marshalling' }
StringTypeObjectiveCRudesheim class >> marshallToPrimitive: aValueObject [
	^
	[
		TFDerivedType string
			marshallToPrimitive:	aValueObject.
	]
		on:	Error
		do:
		[ :error |
			self
				signalMarshalErrorFor:	aValueObject.
		].
]

{ #category : 'accessing' }
StringTypeObjectiveCRudesheim class >> typeName [
	^ 'string'.
]
