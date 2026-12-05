Class {
	#name : 'ObjectTypeObjectiveCRudesheim',
	#superclass : 'TypeObjectiveCRudesheim',
	#category : 'Rudesheim-Objective-C-Private-Type',
	#package : 'Rudesheim-Objective-C-Private',
	#tag : 'Type'
}

{ #category : 'instance creation' }
ObjectTypeObjectiveCRudesheim class >> definitions [
	^
	{
		{
			$@.
			#pointer
		}
	}.
]

{ #category : 'marshalling' }
ObjectTypeObjectiveCRudesheim >> marshalAddress: anAddressExternalAddress [
	^ anAddressExternalAddress.
]

{ #category : 'marshalling' }
ObjectTypeObjectiveCRudesheim >> marshalNil: aNilObject [
	^ ExternalAddress null.
]

{ #category : 'marshalling' }
ObjectTypeObjectiveCRudesheim >> marshalObject: anObjectObjectObjectiveCRudesheim [
	^ anObjectObjectObjectiveCRudesheim address.
]

{ #category : 'marshalling' }
ObjectTypeObjectiveCRudesheim >> marshalString: aStringString [
	^
	(
		Rudesheim ObjectiveC Object
			stringFrom:	aStringString
	) address.
]

{ #category : 'unmarshalling' }
ObjectTypeObjectiveCRudesheim >> unmarshal: aRawObject
receiver: aReceiverObject [
	^ Rudesheim ObjectiveC Object
		fromAddress:	aRawObject.
]
