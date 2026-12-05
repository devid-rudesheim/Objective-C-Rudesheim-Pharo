Class {
	#name : 'ErrorObjectiveCRudesheim',
	#superclass : 'Error',
	#instVars : [
		'selector'
	],
	#category : 'Rudesheim-Objective-C-Private-Error',
	#package : 'Rudesheim-Objective-C-Private',
	#tag : 'Error'
}

{ #category : 'accessing' }
ErrorObjectiveCRudesheim >> selector [
	^ selector.
]

{ #category : 'accessing' }
ErrorObjectiveCRudesheim >> selector: aSelectorSymbol [
	selector := aSelectorSymbol.
]
