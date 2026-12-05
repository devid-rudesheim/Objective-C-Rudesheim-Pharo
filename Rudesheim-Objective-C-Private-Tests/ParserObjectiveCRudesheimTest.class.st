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
			ParserObjectiveCRudesheim
				parse:	'v24@0:8@?16'.
		]
		raise:	UnsupportedTypeErrorObjectiveCRudesheim.
]

{ #category : 'tests' }
ParserObjectiveCRudesheimTest >> testDoubleArgument [
	|
		types
	|

	types :=
		ParserObjectiveCRudesheim
			parse:	'v24@0:8d16'.

	self
		assert:	types last class
		equals:	FloatingPointTypeObjectiveCRudesheim.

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
		ParserObjectiveCRudesheim
			parse:	'v32@0:8^{CGRect={CGPoint=dd}{CGSize=dd}}16q24'.

	self
		assert:	types size
		equals:	5.

	self
		assert:	types last class
		equals:	IntegerTypeObjectiveCRudesheim.
]

{ #category : 'tests' }
ParserObjectiveCRudesheimTest >> testQualifierAndClassNameAreSkipped [
	|
		types
	|

	types :=
		ParserObjectiveCRudesheim
			parse:	'@"NSString"24@0:8r*16'.

	self
		assert:	types size
		equals:	4.

	self
		assert:	types last class
		equals:	PointerTypeObjectiveCRudesheim.
]

{ #category : 'tests' }
ParserObjectiveCRudesheimTest >> testStructIsUnsupported [
	self
		should:
		[
			ParserObjectiveCRudesheim
				parse:	'{CGRect={CGPoint=dd}{CGSize=dd}}16@0:8'.
		]
		raise:	UnsupportedTypeErrorObjectiveCRudesheim.
]

{ #category : 'tests' }
ParserObjectiveCRudesheimTest >> testVoidReturnWithObjectArgument [
	|
		types
	|

	types :=
		ParserObjectiveCRudesheim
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
			VoidTypeObjectiveCRudesheim.
			ObjectTypeObjectiveCRudesheim.
			SelectorTypeObjectiveCRudesheim.
			ObjectTypeObjectiveCRudesheim
		}.
]
