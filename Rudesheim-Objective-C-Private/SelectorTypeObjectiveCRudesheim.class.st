Class {
	#name : 'SelectorTypeObjectiveCRudesheim',
	#superclass : 'DerivedTypeObjectiveCRudesheim',
	#category : 'Rudesheim-Objective-C-Private-Type',
	#package : 'Rudesheim-Objective-C-Private',
	#tag : 'Type'
}

{ #category : 'accessing' }
SelectorTypeObjectiveCRudesheim class >> basicType [
	^ TFBasicType pointer.
]

{ #category : 'definitions' }
SelectorTypeObjectiveCRudesheim class >> encodingCharacters [
	^
	{
		$:
	}.
]

{ #category : 'marshalling' }
SelectorTypeObjectiveCRudesheim class >> marshallToPrimitive: aValueObject [
	aValueObject isString
		ifTrue:
		[
			^ Rudesheim ObjectiveC Library uniqueInstance
				registerSelector:	aValueObject asString.
		].

	(
		aValueObject
			isKindOf:	ExternalAddress
	)
		ifTrue:
		[
			^ aValueObject.
		].

	^ self
		signalMarshalErrorFor:	aValueObject.
]

{ #category : 'accessing' }
SelectorTypeObjectiveCRudesheim class >> typeName [
	^ 'selector'.
]
