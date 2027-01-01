"
Signalled when the FFI primitive refuses the arguments of a send (wrong kind, out of range, not convertible).
"
Class {
	#name : 'ArgumentsRejectedErrorObjectiveCRudesheim',
	#superclass : 'AbstractErrorObjectiveCRudesheim',
	#instVars : [
		'arguments',
		'typeNames'
	],
	#category : 'Rudesheim-Objective-C-Private-Error',
	#package : 'Rudesheim-Objective-C-Private',
	#tag : 'Error'
}

{ #category : 'instance creation' }
ArgumentsRejectedErrorObjectiveCRudesheim class >> selector: aSelectorSymbol
arguments: anArgumentsArray
typeNames: aTypeNamesArray [
	^ self new
		selector:	aSelectorSymbol;
		arguments:	anArgumentsArray;
		typeNames:	aTypeNamesArray;
		yourself.
]

{ #category : 'accessing' }
ArgumentsRejectedErrorObjectiveCRudesheim >> arguments [
	^ arguments.
]

{ #category : 'accessing' }
ArgumentsRejectedErrorObjectiveCRudesheim >> arguments: anArgumentsArray [
	arguments := anArgumentsArray assertNotNilRudesheim.
]

{ #category : 'accessing' }
ArgumentsRejectedErrorObjectiveCRudesheim >> messageText [
	^ self selector printString , ' rejected the arguments ' , self arguments printString , ' (expected ' , self typeNames printString , ')'.
]

{ #category : 'accessing' }
ArgumentsRejectedErrorObjectiveCRudesheim >> typeNames [
	^ typeNames.
]

{ #category : 'accessing' }
ArgumentsRejectedErrorObjectiveCRudesheim >> typeNames: aTypeNamesArray [
	typeNames := aTypeNamesArray assertNotNilRudesheim.
]
