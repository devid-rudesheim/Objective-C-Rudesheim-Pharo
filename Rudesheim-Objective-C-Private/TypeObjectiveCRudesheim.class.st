"
Entry point to the Objective-C type objects. Reached as `Rudesheim ObjectiveC Type` or `TFDerivedType rudesheim objectiveC`. Numeric types and void are plain TFBasicType instances; types that need Objective-C specific marshalling are TFDerivedType subclasses (see DerivedTypeObjectiveCRudesheim).
"
Class {
	#name : 'TypeObjectiveCRudesheim',
	#superclass : 'Object',
	#traits : 'TShouldntNewRudesheim',
	#classTraits : 'TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Objective-C-Private-Type',
	#package : 'Rudesheim-Objective-C-Private',
	#tag : 'Type'
}

{ #category : 'definitions' }
TypeObjectiveCRudesheim class >> basicTypeDefinitions [
	^
	{
		{
			$c.
			#sint8
		}.
		{
			$C.
			#uint8
		}.
		{
			$s.
			#sint16
		}.
		{
			$S.
			#uint16
		}.
		{
			$i.
			#sint32
		}.
		{
			$I.
			#uint32
		}.
		{
			$l.
			#sint32
		}.
		{
			$L.
			#uint32
		}.
		{
			$q.
			#sint64
		}.
		{
			$Q.
			#uint64
		}.
		{
			$d.
			#double
		}.
		{
			$f.
			#float
		}.
		{
			$v.
			#void
		}
	}.
]

{ #category : 'types' }
TypeObjectiveCRudesheim class >> boolean [
	^ Rudesheim ObjectiveC BooleanType uniqueInstance.
]

{ #category : 'types' }
TypeObjectiveCRudesheim class >> classObject [
	^ Rudesheim ObjectiveC ClassType uniqueInstance.
]

{ #category : 'definitions' }
TypeObjectiveCRudesheim class >> derivedTypes [
	^ Rudesheim ObjectiveC DerivedType allSubclasses.
]

{ #category : 'types' }
TypeObjectiveCRudesheim class >> object [
	^ Rudesheim ObjectiveC ObjectType uniqueInstance.
]

{ #category : 'types' }
TypeObjectiveCRudesheim class >> pointer [
	^ Rudesheim ObjectiveC PointerType uniqueInstance.
]

{ #category : 'types' }
TypeObjectiveCRudesheim class >> selector [
	^ Rudesheim ObjectiveC SelectorType uniqueInstance.
]

{ #category : 'types' }
TypeObjectiveCRudesheim class >> string [
	^ Rudesheim ObjectiveC StringType uniqueInstance.
]

{ #category : 'types' }
TypeObjectiveCRudesheim class >> typeForEncoding: anEncodingCharacter [
	self derivedTypes
		detect:
		[ :each |
			each
				definesEncodingCharacter:	anEncodingCharacter.
		]
		ifFound:
		[ :each |
			^ each uniqueInstance.
		].

	self basicTypeDefinitions
		detect:
		[ :each |
			each first = anEncodingCharacter.
		]
		ifFound:
		[ :each |
			^ TFBasicType
				perform:	each second.
		].

	^
	(
		Rudesheim ObjectiveC Error UnsupportedType
			encoding:	anEncodingCharacter
	) signal.
]

{ #category : 'types' }
TypeObjectiveCRudesheim class >> typesForEncodingString: anEncodingString [
	^ Rudesheim ObjectiveC Parser
		parse:	anEncodingString.
]
