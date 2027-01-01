Class {
	#name : 'ClassObjectiveCRudesheimTest',
	#superclass : 'TestCase',
	#category : 'Rudesheim-Objective-C-Private-Tests-Object',
	#package : 'Rudesheim-Objective-C-Private-Tests',
	#tag : 'Object'
}

{ #category : 'tests' }
ClassObjectiveCRudesheimTest >> testNilInterfaceIsRejected [
	self
		should:
		[
			Rudesheim ObjectiveC Class new
				interface:	nil.
		]
		raise:	Rudesheim ShouldNotNil.
]
