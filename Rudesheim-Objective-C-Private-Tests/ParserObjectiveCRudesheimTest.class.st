Class {
	#name : 'ParserObjectiveCRudesheimTest',
	#superclass : 'TestCase',
	#category : 'Rudesheim-Objective-C-Private-Tests-Signature',
	#package : 'Rudesheim-Objective-C-Private-Tests',
	#tag : 'Signature'
}

{ #category : 'tests' }
ParserObjectiveCRudesheimTest >> testBlockIsUnsupported [
	|
		bridge
	|

	bridge := Rudesheim ObjectiveC.

	self
		should:
		[
			bridge Parser
				parse:	'v24@0:8@?16'.
		]
		raise:	bridge Error UnsupportedType.
]

{ #category : 'tests' }
ParserObjectiveCRudesheimTest >> testDoubleArgument [
	|
		bridge
		types
	|

	bridge := Rudesheim ObjectiveC.

	types :=
		bridge Parser
			parse:	'v24@0:8d16'.

	self
		assert:	types last
		equals:	TFBasicType double.
]

{ #category : 'tests' }
ParserObjectiveCRudesheimTest >> testNilStreamIsRejected [
	self
		should:
		[
			Rudesheim ObjectiveC Parser new
				stream:	nil.
		]
		raise:	Rudesheim ShouldNotNil.
]

{ #category : 'tests' }
ParserObjectiveCRudesheimTest >> testPointerToStructIsSkipped [
	|
		bridge
		types
	|

	bridge := Rudesheim ObjectiveC.

	types :=
		bridge Parser
			parse:	'v32@0:8^{CGRect={CGPoint=dd}{CGSize=dd}}16q24'.

	self
		assert:	types size
		equals:	5.

	self
		assert:	types last
		equals:	TFBasicType sint64.
]

{ #category : 'tests' }
ParserObjectiveCRudesheimTest >> testQualifierAndClassNameAreSkipped [
	|
		bridge
		types
	|

	bridge := Rudesheim ObjectiveC.

	types :=
		bridge Parser
			parse:	'@"NSString"24@0:8r*16'.

	self
		assert:	types size
		equals:	4.

	self
		assert:	types last
		equals:	bridge Type string.
]

{ #category : 'tests' }
ParserObjectiveCRudesheimTest >> testStructIsUnsupported [
	|
		bridge
	|

	bridge := Rudesheim ObjectiveC.

	self
		should:
		[
			bridge Parser
				parse:	'{CGRect={CGPoint=dd}{CGSize=dd}}16@0:8'.
		]
		raise:	bridge Error UnsupportedType.
]

{ #category : 'tests' }
ParserObjectiveCRudesheimTest >> testVoidReturnWithObjectArgument [
	|
		bridge
		types
	|

	bridge := Rudesheim ObjectiveC.

	types :=
		bridge Parser
			parse:	'v24@0:8@16'.

	self
		assert:	types asArray
		equals:
		{
			TFBasicType void.
			bridge Type object.
			bridge Type selector.
			bridge Type object
		}.
]
