Class {
	#name : 'ClassTypeObjectiveCRudesheim',
	#superclass : 'ObjectTypeObjectiveCRudesheim',
	#category : 'Rudesheim-Objective-C-Private-Type',
	#package : 'Rudesheim-Objective-C-Private',
	#tag : 'Type'
}

{ #category : 'definitions' }
ClassTypeObjectiveCRudesheim class >> encodingCharacters [
	^
	{
		$#
	}.
]

{ #category : 'unmarshalling' }
ClassTypeObjectiveCRudesheim class >> marshallFromPrimitive: aRawObject [
	^ Rudesheim ObjectiveC Class
		fromAddress:	aRawObject.
]

{ #category : 'accessing' }
ClassTypeObjectiveCRudesheim class >> typeName [
	^ 'class'.
]
