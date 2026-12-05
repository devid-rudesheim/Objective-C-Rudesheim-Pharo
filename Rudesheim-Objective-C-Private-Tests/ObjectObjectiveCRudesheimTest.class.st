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
		)
		equals:	true.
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
ObjectObjectiveCRudesheimTest >> testIntegerArgumentIsRejectedForDouble [
	self
		should:
		[
			self numberInterface
				numberWithDouble:	3.
		]
		raise:	Rudesheim ObjectiveC ArgumentsRejectedError.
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
		raise:	Rudesheim ObjectiveC ArgumentsRejectedError.
]

{ #category : 'tests' }
ObjectObjectiveCRudesheimTest >> testNilArgumentIsAccepted [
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
				isEqual:	nil
		)
		equals:	false.
]

{ #category : 'tests' }
ObjectObjectiveCRudesheimTest >> testNilReturnRaises [
	self
		should:
		[
			(
				Rudesheim ObjectiveC Class
					named:	'NSDictionary'
			) dictionary
				objectForKey:	'missing'.
		]
		raise:	Rudesheim ObjectiveC NilReturnError.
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
ObjectObjectiveCRudesheimTest >> testStringReturn [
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
		assert:	string UTF8String
		equals:	'Hello'.
]

{ #category : 'tests' }
ObjectObjectiveCRudesheimTest >> testStringToObjectArgument [
	|
		dictionary
	|

	dictionary :=
	(
		Rudesheim ObjectiveC Class
			named:	'NSMutableDictionary'
	) dictionary.

	dictionary
		setObject:	'value'
		forKey:	'key'.

	self
		assert:
		(
			dictionary
				objectForKey:	'key'
		) UTF8String
		equals:	'value'.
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

{ #category : 'tests' }
ObjectObjectiveCRudesheimTest >> testVoidReturnsReceiver [
	|
		dictionary
	|

	dictionary :=
	(
		Rudesheim ObjectiveC Class
			named:	'NSMutableDictionary'
	) dictionary.

	self
		assert:	dictionary removeAllObjects
		equals:	dictionary.
]
