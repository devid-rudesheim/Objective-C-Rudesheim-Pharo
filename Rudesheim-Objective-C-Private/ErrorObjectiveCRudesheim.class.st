"
Namespace of the errors signalled by Rudesheim ObjectiveC, reached as Rudesheim ObjectiveC Error.
"
Class {
	#name : 'ErrorObjectiveCRudesheim',
	#superclass : 'Object',
	#traits : 'TShouldntNewRudesheim',
	#classTraits : 'TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Objective-C-Private-Error',
	#package : 'Rudesheim-Objective-C-Private',
	#tag : 'Error'
}

{ #category : 'namespace' }
ErrorObjectiveCRudesheim class >> Abstract [
	^ AbstractErrorObjectiveCRudesheim.
]

{ #category : 'namespace' }
ErrorObjectiveCRudesheim class >> ArgumentsRejected [
	^ ArgumentsRejectedErrorObjectiveCRudesheim.
]

{ #category : 'namespace' }
ErrorObjectiveCRudesheim class >> Arity [
	^ ArityErrorObjectiveCRudesheim.
]

{ #category : 'namespace' }
ErrorObjectiveCRudesheim class >> Marshal [
	^ MarshalErrorObjectiveCRudesheim.
]

{ #category : 'namespace' }
ErrorObjectiveCRudesheim class >> NilReturn [
	^ NilReturnErrorObjectiveCRudesheim.
]

{ #category : 'namespace' }
ErrorObjectiveCRudesheim class >> UnknownClass [
	^ UnknownClassErrorObjectiveCRudesheim.
]

{ #category : 'namespace' }
ErrorObjectiveCRudesheim class >> UnknownSelector [
	^ UnknownSelectorErrorObjectiveCRudesheim.
]

{ #category : 'namespace' }
ErrorObjectiveCRudesheim class >> UnsupportedType [
	^ UnsupportedTypeErrorObjectiveCRudesheim.
]
