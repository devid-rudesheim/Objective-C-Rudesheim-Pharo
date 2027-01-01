Class {
	#name : 'FFIRudesheimTest',
	#superclass : 'TestCase',
	#category : 'Rudesheim-Objective-C-Private-Tests-Namespace',
	#package : 'Rudesheim-Objective-C-Private-Tests',
	#tag : 'Namespace'
}

{ #category : 'tests' }
FFIRudesheimTest >> testNewIsNotImplemented [
	self
		should:
		[
			Rudesheim FFI new.
		]
		raise:	ShouldNotImplement.
]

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
