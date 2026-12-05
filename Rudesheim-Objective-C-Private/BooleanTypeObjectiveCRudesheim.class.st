Class {
	#name : 'BooleanTypeObjectiveCRudesheim',
	#superclass : 'TypeObjectiveCRudesheim',
	#category : 'Rudesheim-Objective-C-Private-Type',
	#package : 'Rudesheim-Objective-C-Private',
	#tag : 'Type'
}

{ #category : 'instance creation' }
BooleanTypeObjectiveCRudesheim class >> definitions [
	^
	{
		{
			$B.
			#uint8
		}
	}.
]

{ #category : 'marshalling' }
BooleanTypeObjectiveCRudesheim >> marshalBoolean: aBooleanBoolean [
	^ aBooleanBoolean asBit.
]

{ #category : 'unmarshalling' }
BooleanTypeObjectiveCRudesheim >> unmarshal: aRawObject
receiver: aReceiverObject [
	^ aRawObject ~= 0.
]
