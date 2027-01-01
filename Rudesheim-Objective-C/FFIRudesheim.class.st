"
Root of the Rudesheim additions around the FFI, reached as `TFDerivedType rudesheim` or `Rudesheim FFI`. Other Rudesheim packages add their own entry points here, as extensions, in the same way as OSRudesheim. Meant to move to a shared FFI package once there is one.
"
Class {
	#name : 'FFIRudesheim',
	#superclass : 'Object',
	#traits : 'TShouldntNewRudesheim',
	#classTraits : 'TShouldntNewRudesheim classTrait',
	#category : 'Rudesheim-Objective-C-Namespace',
	#package : 'Rudesheim-Objective-C',
	#tag : 'Namespace'
}

{ #category : 'namespace' }
FFIRudesheim class >> objectiveC [
	^ Rudesheim ObjectiveC Type.
]
