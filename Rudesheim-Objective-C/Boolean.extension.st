Extension { #name : 'Boolean' }

{ #category : '*Rudesheim-Objective-C' }
Boolean >> marshalForTypeObjectiveC: aTypeTypeObjectiveCRudesheim [
	^ aTypeTypeObjectiveCRudesheim
		marshalBoolean:	self.
]
