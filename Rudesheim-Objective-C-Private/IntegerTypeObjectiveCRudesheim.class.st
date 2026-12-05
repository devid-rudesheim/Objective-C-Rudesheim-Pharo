Class {
	#name : 'IntegerTypeObjectiveCRudesheim',
	#superclass : 'TypeObjectiveCRudesheim',
	#category : 'Rudesheim-Objective-C-Private-Type',
	#package : 'Rudesheim-Objective-C-Private',
	#tag : 'Type'
}

{ #category : 'instance creation' }
IntegerTypeObjectiveCRudesheim class >> definitions [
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
		}
	}.
]

{ #category : 'ranges' }
IntegerTypeObjectiveCRudesheim >> bitCount [
	^ self basicType byteSize * 8.
]

{ #category : 'ranges' }
IntegerTypeObjectiveCRudesheim >> isSigned [
	^ self basicTypeName first = $s.
]

{ #category : 'marshalling' }
IntegerTypeObjectiveCRudesheim >> marshalBoolean: aBooleanBoolean [
	^ aBooleanBoolean asBit.
]

{ #category : 'marshalling' }
IntegerTypeObjectiveCRudesheim >> marshalInteger: anIntegerInteger [
	(
		anIntegerInteger
			between:	self minimum
			and:	self maximum
	)
		ifFalse:
		[
			^ self
				marshalUnsupported:	anIntegerInteger.
		].

	^ anIntegerInteger.
]

{ #category : 'ranges' }
IntegerTypeObjectiveCRudesheim >> maximum [
	self isSigned
		ifFalse:
		[
			^
			(
				2
					raisedTo:	self bitCount
			) - 1.
		].

	^
	(
		2
			raisedTo:	self bitCount - 1
	) - 1.
]

{ #category : 'ranges' }
IntegerTypeObjectiveCRudesheim >> minimum [
	self isSigned
		ifFalse:
		[
			^ 0.
		].

	^
	(
		2
			raisedTo:	self bitCount - 1
	) negated.
]
