Class {
	#name : 'SignatureObjectiveCRudesheimTest',
	#superclass : 'TestCase',
	#category : 'Rudesheim-Objective-C-Private-Tests-Signature',
	#package : 'Rudesheim-Objective-C-Private-Tests',
	#tag : 'Signature'
}

{ #category : 'tests' }
SignatureObjectiveCRudesheimTest >> testNilArgumentTypesIsRejected [
	self
		should:
		[
			Rudesheim ObjectiveC Signature new
				argumentTypes:	nil.
		]
		raise:	Rudesheim ShouldNotNil.
]

{ #category : 'tests' }
SignatureObjectiveCRudesheimTest >> testNilCommandTypeIsRejected [
	self
		should:
		[
			Rudesheim ObjectiveC Signature new
				commandType:	nil.
		]
		raise:	Rudesheim ShouldNotNil.
]

{ #category : 'tests' }
SignatureObjectiveCRudesheimTest >> testNilFunctionIsRejected [
	self
		should:
		[
			Rudesheim ObjectiveC Signature new
				function:	nil.
		]
		raise:	Rudesheim ShouldNotNil.
]

{ #category : 'tests' }
SignatureObjectiveCRudesheimTest >> testNilReceiverTypeIsRejected [
	self
		should:
		[
			Rudesheim ObjectiveC Signature new
				receiverType:	nil.
		]
		raise:	Rudesheim ShouldNotNil.
]

{ #category : 'tests' }
SignatureObjectiveCRudesheimTest >> testNilReturnTypeIsRejected [
	self
		should:
		[
			Rudesheim ObjectiveC Signature new
				returnType:	nil.
		]
		raise:	Rudesheim ShouldNotNil.
]

{ #category : 'tests' }
SignatureObjectiveCRudesheimTest >> testNilSelectorIsRejected [
	self
		should:
		[
			Rudesheim ObjectiveC Signature new
				selector:	nil.
		]
		raise:	Rudesheim ShouldNotNil.
]

{ #category : 'tests' }
SignatureObjectiveCRudesheimTest >> testNilSessionIsRejected [
	self
		should:
		[
			Rudesheim ObjectiveC Signature new
				session:	nil.
		]
		raise:	Rudesheim ShouldNotNil.
]
