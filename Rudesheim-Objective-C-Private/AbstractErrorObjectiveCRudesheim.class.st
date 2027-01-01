"
Base of the errors signalled by Rudesheim ObjectiveC: a handler of it catches all of them.
"
Class {
	#name : 'AbstractErrorObjectiveCRudesheim',
	#superclass : 'Error',
	#instVars : [
		'selector'
	],
	#category : 'Rudesheim-Objective-C-Private-Error',
	#package : 'Rudesheim-Objective-C-Private',
	#tag : 'Error'
}

{ #category : 'accessing' }
AbstractErrorObjectiveCRudesheim >> selector [
	^ selector.
]

{ #category : 'accessing' }
AbstractErrorObjectiveCRudesheim >> selector: aSelectorSymbol [
	selector := aSelectorSymbol assertNotNilRudesheim.
]
