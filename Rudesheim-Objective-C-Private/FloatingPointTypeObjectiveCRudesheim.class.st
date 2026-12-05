Class {
	#name : 'FloatingPointTypeObjectiveCRudesheim',
	#superclass : 'TypeObjectiveCRudesheim',
	#category : 'Rudesheim-Objective-C-Private-Type',
	#package : 'Rudesheim-Objective-C-Private',
	#tag : 'Type'
}

{ #category : 'instance creation' }
FloatingPointTypeObjectiveCRudesheim class >> definitions [
	^
	{
		{
			$d.
			#double
		}.
		{
			$f.
			#float
		}
	}.
]

{ #category : 'marshalling' }
FloatingPointTypeObjectiveCRudesheim >> marshalFloat: aFloatFloat [
	^ aFloatFloat.
]

{ #category : 'marshalling' }
FloatingPointTypeObjectiveCRudesheim >> marshalInteger: anIntegerInteger [
	^ anIntegerInteger asFloat.
]

{ #category : 'marshalling' }
FloatingPointTypeObjectiveCRudesheim >> marshalNumber: aNumberNumber [
	^ aNumberNumber asFloat.
]
