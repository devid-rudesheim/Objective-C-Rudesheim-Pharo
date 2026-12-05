Class {
	#name : 'ObjectObjectiveCRudesheimTest',
	#superclass : 'TestCase',
	#category : 'Rudesheim-Objective-C-Private-Tests',
	#package : 'Rudesheim-Objective-C-Private-Tests'
}

{ #category : 'tests' }
ObjectObjectiveCRudesheimTest >> numberInterface [
	^ ClassObjectiveCRudesheim
		named:	'NSNumber'.
]

{ #category : 'tests' }
ObjectObjectiveCRudesheimTest >> testBooleanReturn [
	|
		number
	|

	number :=
		self numberInterface
			numberWithDouble:	1.0.

	self
		assert:
		(
			number
				isEqualToNumber:	number
		) isNotNil.
]

{ #category : 'tests' }
ObjectObjectiveCRudesheimTest >> testClassIsPassedAndReturnedAsClassObject [
	|
		number
	|

	number :=
		self numberInterface
			numberWithDouble:	1.0.

	self
		assert:	number class
		equals:
		(
			ObjectObjectiveCRudesheim
				interfaceOfObject:	number address
		).

	self
		assert:
		(
			number
				isKindOfClass:	self numberInterface
		).
]

{ #category : 'tests' }
ObjectObjectiveCRudesheimTest >> testDoubleRoundTrip [
	|
		number
	|

	number :=
		self numberInterface
			numberWithDouble:	3.25.

	self
		assert:	number doubleValue
		equals:	3.25.
]

{ #category : 'tests' }
ObjectObjectiveCRudesheimTest >> testGeneratedMethodIsInstalled [
	|
		number
	|

	number :=
		self numberInterface
			numberWithDouble:	1.0.

	number doubleValue.

	self
		assert:
		(
			number class
				includesSelector:	#doubleValue
		).
]

{ #category : 'tests' }
ObjectObjectiveCRudesheimTest >> testIntegerArgumentIsAcceptedForDouble [
	self
		assert:
		(
			self numberInterface
				numberWithDouble:	3
		) doubleValue
		equals:	3.0.
]

{ #category : 'tests' }
ObjectObjectiveCRudesheimTest >> testInterfaceHierarchyFollowsObjectiveC [
	|
		interface
	|

	interface :=
		ObjectObjectiveCRudesheim
			interfaceNamed:	'NSMutableArray'.

	self
		assert:
		(
			interface
				inheritsFrom:
				(
					ObjectObjectiveCRudesheim
						interfaceNamed:	'NSArray'
				)
		).
]

{ #category : 'tests' }
ObjectObjectiveCRudesheimTest >> testMarshalErrorBeforeCall [
	self
		should:
		[
			self numberInterface
				numberWithDouble:	'abc'.
		]
		raise:	MarshalErrorObjectiveCRudesheim.
]

{ #category : 'tests' }
ObjectObjectiveCRudesheimTest >> testStringArgument [
	|
		string
	|

	string :=
	(
		ClassObjectiveCRudesheim
			named:	'NSString'
	)
		stringWithUTF8String:	'Hello'.

	self
		assert:	string length
		equals:	5.
]

{ #category : 'tests' }
ObjectObjectiveCRudesheimTest >> testUnknownClass [
	self
		should:
		[
			ClassObjectiveCRudesheim
				named:	'ThisClassDoesNotExist'.
		]
		raise:	UnknownClassErrorObjectiveCRudesheim.
]

{ #category : 'tests' }
ObjectObjectiveCRudesheimTest >> testUnknownSelector [
	self
		should:
		[
			self numberInterface thisSelectorDoesNotExist.
		]
		raise:	UnknownSelectorErrorObjectiveCRudesheim.
]
