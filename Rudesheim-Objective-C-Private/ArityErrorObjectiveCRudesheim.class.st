Class {
	#name : 'ArityErrorObjectiveCRudesheim',
	#superclass : 'AbstractErrorObjectiveCRudesheim',
	#instVars : [
		'expected',
		'actual'
	],
	#category : 'Rudesheim-Objective-C-Private-Error',
	#package : 'Rudesheim-Objective-C-Private',
	#tag : 'Error'
}

{ #category : 'instance creation' }
ArityErrorObjectiveCRudesheim class >> selector: aSelectorSymbol
expected: anExpectedInteger
actual: anActualInteger [
	^ self new
		selector:	aSelectorSymbol;
		expected:	anExpectedInteger;
		actual:	anActualInteger;
		yourself.
]

{ #category : 'accessing' }
ArityErrorObjectiveCRudesheim >> actual [
	^ actual.
]

{ #category : 'accessing' }
ArityErrorObjectiveCRudesheim >> actual: anActualInteger [
	actual := anActualInteger assertNotNilRudesheim.
]

{ #category : 'accessing' }
ArityErrorObjectiveCRudesheim >> expected [
	^ expected.
]

{ #category : 'accessing' }
ArityErrorObjectiveCRudesheim >> expected: anExpectedInteger [
	expected := anExpectedInteger assertNotNilRudesheim.
]

{ #category : 'accessing' }
ArityErrorObjectiveCRudesheim >> messageText [
	^ self selector printString , ' expects ' , self expected printString , ' arguments but got ' , self actual printString.
]
