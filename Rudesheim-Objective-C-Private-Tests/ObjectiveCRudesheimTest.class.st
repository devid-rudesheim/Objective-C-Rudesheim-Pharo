Class {
	#name : 'ObjectiveCRudesheimTest',
	#superclass : 'TestCase',
	#category : 'Rudesheim-Objective-C-Private-Tests-Namespace',
	#package : 'Rudesheim-Objective-C-Private-Tests',
	#tag : 'Namespace'
}

{ #category : 'tests' }
ObjectiveCRudesheimTest >> testNewIsNotImplemented [
	self
		should:
		[
			Rudesheim ObjectiveC new.
		]
		raise:	ShouldNotImplement.
]
