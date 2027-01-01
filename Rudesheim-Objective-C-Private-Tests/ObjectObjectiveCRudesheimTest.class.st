Class {
	#name : 'ObjectObjectiveCRudesheimTest',
	#superclass : 'TestCase',
	#category : 'Rudesheim-Objective-C-Private-Tests-Object',
	#package : 'Rudesheim-Objective-C-Private-Tests',
	#tag : 'Object'
}

{ #category : 'accessing' }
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
ObjectObjectiveCRudesheimTest >> testGeneratedInterfaceIsClassified [
	self
		assert:
		(
			Rudesheim ObjectiveC Object
				interfaceNamed:	'NSNumber'
		) packageTag name
		equals:	#Generated.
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
		raise:	Rudesheim ObjectiveC Error ArgumentsRejected.
]

{ #category : 'tests' }
ObjectObjectiveCRudesheimTest >> testMarshalErrorBeforeCall [
	self
		should:
		[
			self numberInterface
				numberWithDouble:	'abc'.
		]
		raise:	Rudesheim ObjectiveC Error ArgumentsRejected.
]

{ #category : 'tests' }
ObjectObjectiveCRudesheimTest >> testNewIsNotImplemented [
	self
		should:
		[
			Rudesheim ObjectiveC Object new.
		]
		raise:	ShouldNotImplement.
]

{ #category : 'tests' }
ObjectObjectiveCRudesheimTest >> testNilAddressIsRejected [
	self
		should:
		[
			Rudesheim ObjectiveC Object basicNew
				address:	nil.
		]
		raise:	Rudesheim ShouldNotNil.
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
ObjectObjectiveCRudesheimTest >> testNilObjectiveCClassNameIsRejected [
	self
		should:
		[
			Rudesheim ObjectiveC Object
				objectiveCClassName:	nil.
		]
		raise:	Rudesheim ShouldNotNil.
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
		raise:	Rudesheim ObjectiveC Error NilReturn.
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
		raise:	bridge Error UnknownClass.
]

{ #category : 'tests' }
ObjectObjectiveCRudesheimTest >> testUnknownSelector [
	self
		should:
		[
			self numberInterface thisSelectorDoesNotExist.
		]
		raise:	Rudesheim ObjectiveC Error UnknownSelector.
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
