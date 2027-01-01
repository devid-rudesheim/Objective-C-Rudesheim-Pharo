Class {
	#name : 'ErrorObjectiveCRudesheimTest',
	#superclass : 'TestCase',
	#category : 'Rudesheim-Objective-C-Private-Tests-Error',
	#package : 'Rudesheim-Objective-C-Private-Tests',
	#tag : 'Error'
}

{ #category : 'tests' }
ErrorObjectiveCRudesheimTest >> testSignalAbstract [
	self
		should:
		[
			Rudesheim ObjectiveC Error Abstract signal.
		]
		raise:	Rudesheim ObjectiveC Error Abstract.
]

{ #category : 'tests' }
ErrorObjectiveCRudesheimTest >> testSignalArgumentsRejected [
	self
		should:
		[
			Rudesheim ObjectiveC Error ArgumentsRejected signal.
		]
		raise:	Rudesheim ObjectiveC Error ArgumentsRejected.
]

{ #category : 'tests' }
ErrorObjectiveCRudesheimTest >> testSignalArity [
	self
		should:
		[
			Rudesheim ObjectiveC Error Arity signal.
		]
		raise:	Rudesheim ObjectiveC Error Arity.
]

{ #category : 'tests' }
ErrorObjectiveCRudesheimTest >> testSignalMarshal [
	self
		should:
		[
			Rudesheim ObjectiveC Error Marshal signal.
		]
		raise:	Rudesheim ObjectiveC Error Marshal.
]

{ #category : 'tests' }
ErrorObjectiveCRudesheimTest >> testSignalNilReturn [
	self
		should:
		[
			Rudesheim ObjectiveC Error NilReturn signal.
		]
		raise:	Rudesheim ObjectiveC Error NilReturn.
]

{ #category : 'tests' }
ErrorObjectiveCRudesheimTest >> testSignalUnknownClass [
	self
		should:
		[
			Rudesheim ObjectiveC Error UnknownClass signal.
		]
		raise:	Rudesheim ObjectiveC Error UnknownClass.
]

{ #category : 'tests' }
ErrorObjectiveCRudesheimTest >> testSignalUnknownSelector [
	self
		should:
		[
			Rudesheim ObjectiveC Error UnknownSelector signal.
		]
		raise:	Rudesheim ObjectiveC Error UnknownSelector.
]

{ #category : 'tests' }
ErrorObjectiveCRudesheimTest >> testSignalUnsupportedType [
	self
		should:
		[
			Rudesheim ObjectiveC Error UnsupportedType signal.
		]
		raise:	Rudesheim ObjectiveC Error UnsupportedType.
]
