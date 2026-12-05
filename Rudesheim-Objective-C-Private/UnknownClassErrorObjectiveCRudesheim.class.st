Class {
	#name : 'UnknownClassErrorObjectiveCRudesheim',
	#superclass : 'ErrorObjectiveCRudesheim',
	#instVars : [
		'className'
	],
	#category : 'Rudesheim-Objective-C-Private-Error',
	#package : 'Rudesheim-Objective-C-Private',
	#tag : 'Error'
}

{ #category : 'instance creation' }
UnknownClassErrorObjectiveCRudesheim class >> className: aClassNameString [
	^ self new
		className:	aClassNameString;
		yourself.
]

{ #category : 'accessing' }
UnknownClassErrorObjectiveCRudesheim >> className [
	^ className.
]

{ #category : 'accessing' }
UnknownClassErrorObjectiveCRudesheim >> className: aClassNameString [
	className := aClassNameString.
]

{ #category : 'accessing' }
UnknownClassErrorObjectiveCRudesheim >> messageText [
	^ 'Objective-C class not found: ' , self className printString.
]
