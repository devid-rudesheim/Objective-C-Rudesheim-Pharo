Extension { #name : 'Number' }

{ #category : '*Rudesheim-Objective-C' }
Number >> marshalForTypeObjectiveC: aTypeTypeObjectiveCRudesheim [
	^ aTypeTypeObjectiveCRudesheim
		marshalNumber:	self.
]
