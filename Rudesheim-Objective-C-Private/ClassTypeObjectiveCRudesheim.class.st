Class {
	#name : 'ClassTypeObjectiveCRudesheim',
	#superclass : 'ObjectTypeObjectiveCRudesheim',
	#category : 'Rudesheim-Objective-C-Private-Type',
	#package : 'Rudesheim-Objective-C-Private',
	#tag : 'Type'
}

{ #category : 'instance creation' }
ClassTypeObjectiveCRudesheim class >> definitions [
	^
	{
		{
			$#.
			#pointer
		}
	}.
]

{ #category : 'unmarshalling' }
ClassTypeObjectiveCRudesheim >> unmarshal: aRawObject
receiver: aReceiverObject [
	^ Rudesheim ObjectiveC Class
		fromAddress:	aRawObject.
]
