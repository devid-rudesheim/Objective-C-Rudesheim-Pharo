Extension { #name : 'ExternalAddress' }

{ #category : '*Rudesheim-Objective-C' }
ExternalAddress >> marshalForTypeObjectiveC: aTypeTypeObjectiveCRudesheim [
	^ aTypeTypeObjectiveCRudesheim
		marshalAddress:	self.
]
