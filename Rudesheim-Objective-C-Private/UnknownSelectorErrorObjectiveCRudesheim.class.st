Class {
	#name : 'UnknownSelectorErrorObjectiveCRudesheim',
	#superclass : 'AbstractErrorObjectiveCRudesheim',
	#instVars : [
		'className'
	],
	#category : 'Rudesheim-Objective-C-Private-Error',
	#package : 'Rudesheim-Objective-C-Private',
	#tag : 'Error'
}

{ #category : 'instance creation' }
UnknownSelectorErrorObjectiveCRudesheim class >> selector: aSelectorSymbol
className: aClassNameString [
	^ self new
		selector:	aSelectorSymbol;
		className:	aClassNameString;
		yourself.
]

{ #category : 'introspection' }
UnknownSelectorErrorObjectiveCRudesheim >> className [
	^ className.
]

{ #category : 'accessing' }
UnknownSelectorErrorObjectiveCRudesheim >> className: aClassNameString [
	className := aClassNameString assertNotNilRudesheim.
]

{ #category : 'accessing' }
UnknownSelectorErrorObjectiveCRudesheim >> messageText [
	^ self className , ' does not respond to ' , self selector printString.
]
