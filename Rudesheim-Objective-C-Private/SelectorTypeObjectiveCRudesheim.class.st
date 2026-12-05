Class {
	#name : 'SelectorTypeObjectiveCRudesheim',
	#superclass : 'TypeObjectiveCRudesheim',
	#category : 'Rudesheim-Objective-C-Private-Type',
	#package : 'Rudesheim-Objective-C-Private',
	#tag : 'Type'
}

{ #category : 'instance creation' }
SelectorTypeObjectiveCRudesheim class >> definitions [
	^
	{
		{
			$:.
			#pointer
		}
	}.
]

{ #category : 'marshalling' }
SelectorTypeObjectiveCRudesheim >> marshalAddress: anAddressExternalAddress [
	^ anAddressExternalAddress.
]

{ #category : 'marshalling' }
SelectorTypeObjectiveCRudesheim >> marshalString: aStringString [
	^ Rudesheim ObjectiveC Library uniqueInstance
		registerSelector:	aStringString asString.
]
