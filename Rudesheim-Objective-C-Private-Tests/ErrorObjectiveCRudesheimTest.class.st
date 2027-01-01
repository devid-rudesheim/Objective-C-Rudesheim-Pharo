Class {
	#name : 'ErrorObjectiveCRudesheimTest',
	#superclass : 'TestCase',
	#category : 'Rudesheim-Objective-C-Private-Tests-Error',
	#package : 'Rudesheim-Objective-C-Private-Tests',
	#tag : 'Error'
}

{ #category : 'tests' }
ErrorObjectiveCRudesheimTest >> testNewIsNotImplemented [
	self
		should:
		[
			Rudesheim ObjectiveC Error new.
		]
		raise:	ShouldNotImplement.
]

{ #category : 'tests' }
ErrorObjectiveCRudesheimTest >> testNilActualIsRejected [
	self
		should:
		[
			Rudesheim ObjectiveC Error Arity new
				actual:	nil.
		]
		raise:	Rudesheim ShouldNotNil.
]

{ #category : 'tests' }
ErrorObjectiveCRudesheimTest >> testNilArgumentIndexIsRejected [
	self
		should:
		[
			Rudesheim ObjectiveC Error Marshal new
				argumentIndex:	nil.
		]
		raise:	Rudesheim ShouldNotNil.
]

{ #category : 'tests' }
ErrorObjectiveCRudesheimTest >> testNilArgumentsIsRejected [
	self
		should:
		[
			Rudesheim ObjectiveC Error ArgumentsRejected new
				arguments:	nil.
		]
		raise:	Rudesheim ShouldNotNil.
]

{ #category : 'tests' }
ErrorObjectiveCRudesheimTest >> testNilEncodingIsRejected [
	self
		should:
		[
			Rudesheim ObjectiveC Error UnsupportedType new
				encoding:	nil.
		]
		raise:	Rudesheim ShouldNotNil.
]

{ #category : 'tests' }
ErrorObjectiveCRudesheimTest >> testNilExpectedCountIsRejected [
	self
		should:
		[
			Rudesheim ObjectiveC Error Arity new
				expected:	nil.
		]
		raise:	Rudesheim ShouldNotNil.
]

{ #category : 'tests' }
ErrorObjectiveCRudesheimTest >> testNilExpectedTypeIsRejected [
	self
		should:
		[
			Rudesheim ObjectiveC Error Marshal new
				expected:	nil.
		]
		raise:	Rudesheim ShouldNotNil.
]

{ #category : 'tests' }
ErrorObjectiveCRudesheimTest >> testNilReceiverClassNameIsRejected [
	self
		should:
		[
			Rudesheim ObjectiveC Error UnknownSelector new
				className:	nil.
		]
		raise:	Rudesheim ShouldNotNil.
]

{ #category : 'tests' }
ErrorObjectiveCRudesheimTest >> testNilSelectorIsRejected [
	self
		should:
		[
			Rudesheim ObjectiveC Error Abstract new
				selector:	nil.
		]
		raise:	Rudesheim ShouldNotNil.
]

{ #category : 'tests' }
ErrorObjectiveCRudesheimTest >> testNilTypeNamesIsRejected [
	self
		should:
		[
			Rudesheim ObjectiveC Error ArgumentsRejected new
				typeNames:	nil.
		]
		raise:	Rudesheim ShouldNotNil.
]

{ #category : 'tests' }
ErrorObjectiveCRudesheimTest >> testNilUnknownClassNameIsRejected [
	self
		should:
		[
			Rudesheim ObjectiveC Error UnknownClass new
				className:	nil.
		]
		raise:	Rudesheim ShouldNotNil.
]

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
