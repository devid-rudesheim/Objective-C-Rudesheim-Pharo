Class {
	#name : 'ParserObjectiveCRudesheimTest',
	#superclass : 'TestCase',
	#category : 'Rudesheim-Objective-C-Private-Tests',
	#package : 'Rudesheim-Objective-C-Private-Tests'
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
		raise:	bridge UnsupportedTypeError.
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
		assert:	types last class
		equals:	bridge FloatingPointType.

	self
		assert:	types last encoding
		equals:	$d.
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
		assert:	types last class
		equals:	bridge IntegerType.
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
		assert:	types last class
		equals:	bridge PointerType.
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
		raise:	bridge UnsupportedTypeError.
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
			bridge VoidType.
			bridge ObjectType.
			bridge SelectorType.
			bridge ObjectType
		}.
]
