Class {
	#name : 'UnsupportedTypeErrorObjectiveCRudesheim',
	#superclass : 'AbstractErrorObjectiveCRudesheim',
	#instVars : [
		'encoding'
	],
	#category : 'Rudesheim-Objective-C-Private-Error',
	#package : 'Rudesheim-Objective-C-Private',
	#tag : 'Error'
}

{ #category : 'instance creation' }
UnsupportedTypeErrorObjectiveCRudesheim class >> encoding: anEncodingCharacter [
	^ self new
		encoding:	anEncodingCharacter;
		yourself.
]

{ #category : 'accessing' }
UnsupportedTypeErrorObjectiveCRudesheim >> encoding [
	^ encoding.
]

{ #category : 'accessing' }
UnsupportedTypeErrorObjectiveCRudesheim >> encoding: anEncodingCharacter [
	encoding := anEncodingCharacter assertNotNilRudesheim.
]

{ #category : 'accessing' }
UnsupportedTypeErrorObjectiveCRudesheim >> messageText [
	^ 'Unsupported Objective-C type encoding: ' , self encoding printString.
]
