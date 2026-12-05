Class {
	#name : 'PointerTypeObjectiveCRudesheim',
	#superclass : 'TypeObjectiveCRudesheim',
	#instVars : [
		'owned'
	],
	#category : 'Rudesheim-Objective-C-Private-Type',
	#package : 'Rudesheim-Objective-C-Private',
	#tag : 'Type'
}

{ #category : 'instance creation' }
PointerTypeObjectiveCRudesheim class >> definitions [
	^
	{
		{
			$^.
			#pointer
		}.
		{
			$*.
			#pointer
		}
	}.
]

{ #category : 'accessing' }
PointerTypeObjectiveCRudesheim >> defaultOwned [
	^ Set new.
]

{ #category : 'marshalling' }
PointerTypeObjectiveCRudesheim >> marshalAddress: anAddressExternalAddress [
	^ anAddressExternalAddress.
]

{ #category : 'marshalling' }
PointerTypeObjectiveCRudesheim >> marshalNil: aNilObject [
	^ ExternalAddress null.
]

{ #category : 'marshalling' }
PointerTypeObjectiveCRudesheim >> marshalObject: anObjectObjectObjectiveCRudesheim [
	^ anObjectObjectObjectiveCRudesheim address.
]

{ #category : 'marshalling' }
PointerTypeObjectiveCRudesheim >> marshalString: aStringString [
	|
		allocated
	|

	allocated :=
		ExternalAddress
			fromString:	aStringString asString.

	self owned
		add:	allocated asInteger.

	^ allocated.
]

{ #category : 'accessing' }
PointerTypeObjectiveCRudesheim >> owned [
	^ owned
		ifNil:
		[
			owned := self defaultOwned.
		].
]

{ #category : 'releasing' }
PointerTypeObjectiveCRudesheim >> release: aRawObject [
	(
		self owned
			remove:	aRawObject asInteger
			ifAbsent:
			[
				^ self.
			]
	)
		ifNil:
		[
			^ self.
		].

	aRawObject free.
]
