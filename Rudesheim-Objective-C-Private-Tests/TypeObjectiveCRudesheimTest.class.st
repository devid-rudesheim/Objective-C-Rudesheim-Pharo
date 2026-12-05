Class {
	#name : 'TypeObjectiveCRudesheimTest',
	#superclass : 'TestCase',
	#category : 'Rudesheim-Objective-C-Private-Tests',
	#package : 'Rudesheim-Objective-C-Private-Tests'
}

{ #category : 'tests' }
TypeObjectiveCRudesheimTest >> testBooleanAcceptsOnlyBoolean [
	self
		assert:
		(
			(
				self
					type:	$B
			)
				marshal:	true
		)
		equals:	1.

	self
		should:
		[
			(
				self
					type:	$B
			)
				marshal:	1.
		]
		raise:	Rudesheim ObjectiveC MarshalError.
]

{ #category : 'tests' }
TypeObjectiveCRudesheimTest >> testDoubleAcceptsIntegerAndFloat [
	self
		assert:
		(
			(
				self
					type:	$d
			)
				marshal:	3
		)
		equals:	3.0.

	self
		assert:
		(
			(
				self
					type:	$d
			)
				marshal:	2.5
		)
		equals:	2.5.
]

{ #category : 'tests' }
TypeObjectiveCRudesheimTest >> testDoubleRejectsStringAndNil [
	|
		bridge
	|

	bridge := Rudesheim ObjectiveC.

	self
		should:
		[
			(
				self
					type:	$d
			)
				marshal:	'abc'.
		]
		raise:	bridge MarshalError.

	self
		should:
		[
			(
				self
					type:	$d
			)
				marshal:	nil.
		]
		raise:	bridge MarshalError.
]

{ #category : 'tests' }
TypeObjectiveCRudesheimTest >> testIntegerRejectsFloatAndOutOfRange [
	|
		bridge
	|

	bridge := Rudesheim ObjectiveC.

	self
		should:
		[
			(
				self
					type:	$i
			)
				marshal:	1.5.
		]
		raise:	bridge MarshalError.

	self
		should:
		[
			(
				self
					type:	$C
			)
				marshal:	256.
		]
		raise:	bridge MarshalError.

	self
		assert:
		(
			(
				self
					type:	$C
			)
				marshal:	255
		)
		equals:	255.
]

{ #category : 'tests' }
TypeObjectiveCRudesheimTest >> testObjectAcceptsNil [
	self
		assert:
		(
			(
				self
					type:	$@
			)
				marshal:	nil
		) isNull.
]

{ #category : 'tests' }
TypeObjectiveCRudesheimTest >> testObjectRejectsFloat [
	self
		should:
		[
			(
				self
					type:	$@
			)
				marshal:	1.5.
		]
		raise:	Rudesheim ObjectiveC MarshalError.
]

{ #category : 'tests' }
TypeObjectiveCRudesheimTest >> type: anEncodingCharacter [
	^ Rudesheim ObjectiveC Type
		fromEncodingCharacter:	anEncodingCharacter.
]
