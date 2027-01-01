"
Signalled when an Objective-C method returns nil (NULL) where an object, class or string was expected.
"
Class {
	#name : 'NilReturnErrorObjectiveCRudesheim',
	#superclass : 'AbstractErrorObjectiveCRudesheim',
	#category : 'Rudesheim-Objective-C-Private-Error',
	#package : 'Rudesheim-Objective-C-Private',
	#tag : 'Error'
}

{ #category : 'accessing' }
NilReturnErrorObjectiveCRudesheim >> messageText [
	^ self selector printString , ' returned nil'.
]
