Class {
	#name : 'MarshalErrorObjectiveCRudesheim',
	#superclass : 'ErrorObjectiveCRudesheim',
	#instVars : [
		'argumentIndex',
		'type',
		'badValue'
	],
	#category : 'Rudesheim-Objective-C-Private-Error',
	#package : 'Rudesheim-Objective-C-Private',
	#tag : 'Error'
}

{ #category : 'instance creation' }
MarshalErrorObjectiveCRudesheim class >> type: aTypeTypeObjectiveCRudesheim
badValue: aBadValueObject [
	^ self new
		type:	aTypeTypeObjectiveCRudesheim;
		badValue:	aBadValueObject;
		yourself.
]

{ #category : 'accessing' }
MarshalErrorObjectiveCRudesheim >> argumentIndex [
	^ argumentIndex.
]

{ #category : 'accessing' }
MarshalErrorObjectiveCRudesheim >> argumentIndex: anArgumentIndexInteger [
	argumentIndex := anArgumentIndexInteger.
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
MarshalErrorObjectiveCRudesheim >> messageText [
	^ self selector printString , ' argument ' , self argumentIndex printString , ' (' , self type encoding printString , '): cannot pass ' , self badValue printString.
]

{ #category : 'accessing' }
MarshalErrorObjectiveCRudesheim >> type [
	^ type.
]

{ #category : 'accessing' }
MarshalErrorObjectiveCRudesheim >> type: aTypeTypeObjectiveCRudesheim [
	type := aTypeTypeObjectiveCRudesheim.
]
