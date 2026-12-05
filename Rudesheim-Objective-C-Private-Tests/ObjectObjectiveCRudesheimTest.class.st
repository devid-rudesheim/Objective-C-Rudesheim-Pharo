Class {
	#name : 'ObjectObjectiveCRudesheimTest',
	#superclass : 'TestCase',
	#category : 'Rudesheim-Objective-C-Private-Tests',
	#package : 'Rudesheim-Objective-C-Private-Tests'
}

{ #category : 'tests' }
ObjectObjectiveCRudesheimTest >> numberInterface [
	^ Rudesheim ObjectiveC Class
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
			Rudesheim ObjectiveC Object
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
		bridge
		interface
	|

	bridge := Rudesheim ObjectiveC.

	interface :=
		bridge Object
			interfaceNamed:	'NSMutableArray'.

	self
		assert:
		(
			interface
				inheritsFrom:
				(
					bridge Object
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
		raise:	Rudesheim ObjectiveC MarshalError.
]

{ #category : 'tests' }
ObjectObjectiveCRudesheimTest >> testStringArgument [
	|
		string
	|

	string :=
	(
		Rudesheim ObjectiveC Class
			named:	'NSString'
	)
		stringWithUTF8String:	'Hello'.

	self
		assert:	string length
		equals:	5.
]

{ #category : 'tests' }
ObjectObjectiveCRudesheimTest >> testUnknownClass [
	|
		bridge
	|

	bridge := Rudesheim ObjectiveC.

	self
		should:
		[
			bridge Class
				named:	'ThisClassDoesNotExist'.
		]
		raise:	bridge UnknownClassError.
]

{ #category : 'tests' }
ObjectObjectiveCRudesheimTest >> testUnknownSelector [
	self
		should:
		[
			self numberInterface thisSelectorDoesNotExist.
		]
		raise:	Rudesheim ObjectiveC UnknownSelectorError.
]
