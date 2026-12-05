Class {
	#name : 'ParserObjectiveCRudesheimTest',
	#superclass : 'TestCase',
	#category : 'Rudesheim-Objective-C-Private-Tests',
	#package : 'Rudesheim-Objective-C-Private-Tests'
}

{ #category : 'tests' }
ParserObjectiveCRudesheimTest >> testBlockIsUnsupported [
	self
		should:
		[
			Rudesheim ObjectiveC Parser
				parse:	'v24@0:8@?16'.
		]
		raise:	Rudesheim ObjectiveC UnsupportedTypeError.
]

{ #category : 'tests' }
ParserObjectiveCRudesheimTest >> testDoubleArgument [
	|
		types
	|

	types :=
		Rudesheim ObjectiveC Parser
			parse:	'v24@0:8d16'.

	self
		assert:	types last class
		equals:	Rudesheim ObjectiveC FloatingPointType.

	self
		assert:	types last encoding
		equals:	$d.
]

{ #category : 'tests' }
ParserObjectiveCRudesheimTest >> testPointerToStructIsSkipped [
	|
		types
	|

	types :=
		Rudesheim ObjectiveC Parser
			parse:	'v32@0:8^{CGRect={CGPoint=dd}{CGSize=dd}}16q24'.

	self
		assert:	types size
		equals:	5.

	self
		assert:	types last class
		equals:	Rudesheim ObjectiveC IntegerType.
]

{ #category : 'tests' }
ParserObjectiveCRudesheimTest >> testQualifierAndClassNameAreSkipped [
	|
		types
	|

	types :=
		Rudesheim ObjectiveC Parser
			parse:	'@"NSString"24@0:8r*16'.

	self
		assert:	types size
		equals:	4.

	self
		assert:	types last class
		equals:	Rudesheim ObjectiveC PointerType.
]

{ #category : 'tests' }
ParserObjectiveCRudesheimTest >> testStructIsUnsupported [
	self
		should:
		[
			Rudesheim ObjectiveC Parser
				parse:	'{CGRect={CGPoint=dd}{CGSize=dd}}16@0:8'.
		]
		raise:	Rudesheim ObjectiveC UnsupportedTypeError.
]

{ #category : 'tests' }
ParserObjectiveCRudesheimTest >> testVoidReturnWithObjectArgument [
	|
		types
	|

	types :=
		Rudesheim ObjectiveC Parser
			parse:	'v24@0:8@16'.

	self
		assert:
		(
			types
				collect:
				[ :each |
					each class.
				]
		) asArray
		equals:
		{
			Rudesheim ObjectiveC VoidType.
			Rudesheim ObjectiveC ObjectType.
			Rudesheim ObjectiveC SelectorType.
			Rudesheim ObjectiveC ObjectType
		}.
]
