Class {
	#name : 'VoidTypeObjectiveCRudesheim',
	#superclass : 'TypeObjectiveCRudesheim',
	#category : 'Rudesheim-Objective-C-Private-Type',
	#package : 'Rudesheim-Objective-C-Private',
	#tag : 'Type'
}

{ #category : 'instance creation' }
VoidTypeObjectiveCRudesheim class >> definitions [
	^
	{
		{
			$v.
			#void
		}
	}.
]

{ #category : 'unmarshalling' }
VoidTypeObjectiveCRudesheim >> unmarshal: aRawObject
receiver: aReceiverObject [
	^ aReceiverObject.
]
