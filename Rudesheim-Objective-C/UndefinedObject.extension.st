Extension { #name : 'UndefinedObject' }

{ #category : '*Rudesheim-Objective-C' }
UndefinedObject >> marshalForTypeObjectiveC: aTypeTypeObjectiveCRudesheim [
	^ aTypeTypeObjectiveCRudesheim
		marshalNil:	self.
]
