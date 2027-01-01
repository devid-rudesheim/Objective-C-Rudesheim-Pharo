Class {
	#name : 'TypeObjectiveCRudesheimTest',
	#superclass : 'TestCase',
	#category : 'Rudesheim-Objective-C-Private-Tests-Type',
	#package : 'Rudesheim-Objective-C-Private-Tests',
	#tag : 'Type'
}

{ #category : 'tests' }
TypeObjectiveCRudesheimTest >> testBooleanAcceptsOnlyBoolean [
	|
		bridge
	|

	bridge := Rudesheim ObjectiveC.

	self
		assert:
		(
			bridge Type boolean
				marshallToPrimitive:	true
		)
		equals:	1.

	self
		should:
		[
			bridge Type boolean
				marshallToPrimitive:	1.
		]
		raise:	bridge Error Marshal.
]

{ #category : 'tests' }
TypeObjectiveCRudesheimTest >> testBooleanReportsNilAsMarshalError [
	self
		should:
		[
			Rudesheim ObjectiveC Type boolean
				marshallToPrimitive:	nil.
		]
		raise:	Rudesheim ObjectiveC Error Marshal.
]

{ #category : 'tests' }
TypeObjectiveCRudesheimTest >> testNewIsNotImplemented [
	self
		should:
		[
			Rudesheim ObjectiveC Type new.
		]
		raise:	ShouldNotImplement.
]

{ #category : 'tests' }
TypeObjectiveCRudesheimTest >> testNumericEncodingsAreBasicTypes [
	|
		bridge
	|

	bridge := Rudesheim ObjectiveC.

	self
		assert:
		(
			bridge Type
				typeForEncoding:	$d
		)
		equals:	TFBasicType double.

	self
		assert:
		(
			bridge Type
				typeForEncoding:	$v
		)
		equals:	TFBasicType void.
]

{ #category : 'tests' }
TypeObjectiveCRudesheimTest >> testObjectEncodingIsDerivedType [
	|
		bridge
	|

	bridge := Rudesheim ObjectiveC.

	self
		assert:
		(
			bridge Type
				typeForEncoding:	$@
		)
		equals:	bridge Type object.

	self
		assert:
		(
			bridge Type
				typeForEncoding:	$#
		)
		equals:	bridge Type classObject.
]

{ #category : 'tests' }
TypeObjectiveCRudesheimTest >> testObjectMarshalsNilAndString [
	|
		address
	|

	self
		assert:
		(
			Rudesheim ObjectiveC Type object
				marshallToPrimitive:	nil
		) isNull.

	address :=
		Rudesheim ObjectiveC Type object
			marshallToPrimitive:	'text'.

	self
		deny:	address isNull.

	self
		should:
		[
			Rudesheim ObjectiveC Type object
				marshallToPrimitive:	1.5.
		]
		raise:	Rudesheim ObjectiveC Error Marshal.
]

{ #category : 'tests' }
TypeObjectiveCRudesheimTest >> testObjectReturningNullRaises [
	self
		should:
		[
			Rudesheim ObjectiveC Type object
				marshallFromPrimitive:	ExternalAddress null.
		]
		raise:	Rudesheim ObjectiveC Error NilReturn.
]

{ #category : 'tests' }
TypeObjectiveCRudesheimTest >> testPointerAcceptsNilAndExternalAddress [
	|
		bridge
	|

	bridge := Rudesheim ObjectiveC.

	self
		assert:
		(
			bridge Type pointer
				marshallToPrimitive:	nil
		) isNull.

	self
		assert:
		(
			bridge Type pointer
				marshallToPrimitive:	ExternalAddress null
		) isNull.
]

{ #category : 'tests' }
TypeObjectiveCRudesheimTest >> testSelectorMarshalsString [
	self
		deny:
		(
			Rudesheim ObjectiveC Type selector
				marshallToPrimitive:	#description
		) isNull.
]

{ #category : 'tests' }
TypeObjectiveCRudesheimTest >> testUnsupportedEncodingRaises [
	self
		should:
		[
			Rudesheim ObjectiveC Type
				typeForEncoding:	$?.
		]
		raise:	Rudesheim ObjectiveC Error UnsupportedType.
]
