Extension { #name : 'Integer' }

{ #category : '*Rudesheim-Objective-C' }
Integer >> marshalForTypeObjectiveC: aTypeTypeObjectiveCRudesheim [
	^ aTypeTypeObjectiveCRudesheim
		marshalInteger:	self.
]
