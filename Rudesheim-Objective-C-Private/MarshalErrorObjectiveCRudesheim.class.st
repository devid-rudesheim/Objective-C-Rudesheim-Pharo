Class {
	#name : 'MarshalErrorObjectiveCRudesheim',
	#superclass : 'AbstractErrorObjectiveCRudesheim',
	#instVars : [
		'argumentIndex',
		'expected',
		'badValue'
	],
	#category : 'Rudesheim-Objective-C-Private-Error',
	#package : 'Rudesheim-Objective-C-Private',
	#tag : 'Error'
}

{ #category : 'instance creation' }
MarshalErrorObjectiveCRudesheim class >> expected: anExpectedString
badValue: aBadValueObject [
	^ self new
		expected:	anExpectedString;
		badValue:	aBadValueObject;
		yourself.
]

{ #category : 'accessing' }
MarshalErrorObjectiveCRudesheim >> argumentIndex [
	^ argumentIndex.
]

{ #category : 'accessing' }
MarshalErrorObjectiveCRudesheim >> argumentIndex: anArgumentIndexInteger [
	argumentIndex := anArgumentIndexInteger assertNotNilRudesheim.
]

{ #category : 'accessing' }
MarshalErrorObjectiveCRudesheim >> badValue [
	^ badValue.
]

{ #category : 'accessing' }
MarshalErrorObjectiveCRudesheim >> badValue: aBadValueObject [
	badValue := aBadValueObject.
]

{ #category : 'accessing' }
MarshalErrorObjectiveCRudesheim >> expected [
	^ expected.
]

{ #category : 'accessing' }
MarshalErrorObjectiveCRudesheim >> expected: anExpectedString [
	expected := anExpectedString assertNotNilRudesheim.
]

{ #category : 'accessing' }
MarshalErrorObjectiveCRudesheim >> messageText [
	^ self selector printString , ' argument ' , self argumentIndex printString , ' (' , self expected , '): cannot pass ' , self badValue printString.
]
