Class {
	#name : 'FFIRudesheimTest',
	#superclass : 'TestCase',
	#category : 'Rudesheim-Objective-C-Private-Tests-Namespace',
	#package : 'Rudesheim-Objective-C-Private-Tests',
	#tag : 'Namespace'
}

{ #category : 'tests' }
FFIRudesheimTest >> testObjectiveCFindsTypes [
	self
		assert:
		(
			TFDerivedType rudesheim objectiveC
				typeForEncoding:	$d
		)
		equals:	TFBasicType double.
]
