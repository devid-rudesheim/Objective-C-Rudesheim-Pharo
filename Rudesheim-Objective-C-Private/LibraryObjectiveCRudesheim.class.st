Class {
	#name : 'LibraryObjectiveCRudesheim',
	#superclass : 'FFILibrary',
	#category : 'Rudesheim-Objective-C-Private-Library',
	#package : 'Rudesheim-Objective-C-Private',
	#tag : 'Library'
}

{ #category : 'class definition' }
LibraryObjectiveCRudesheim >> addMethodTo: aClassAddress
selector: aSelectorAddress
implementation: anImplementationFFICallback
signature: aTypeEncodingString [
	^ self
		ffiCall:	#( int class_addMethod #(void #* aClassAddress #, void #* aSelectorAddress #, void #* anImplementationFFICallback #, char #* aTypeEncodingString) ).
]

{ #category : 'class definition' }
LibraryObjectiveCRudesheim >> allocateClassPair: aSuperclassAddress
name: aNameString
extraBytes: anExtraBytesInteger [
	^ self
		ffiCall:	#( void #* objc_allocateClassPair #(void #* aSuperclassAddress #, char #* aNameString #, size_t anExtraBytesInteger) ).
]

{ #category : 'runtime' }
LibraryObjectiveCRudesheim >> classMethodOf: aClassAddress
selector: aSelectorAddress [
	^ self
		ffiCall:	#( void #* class_getClassMethod #(void #* aClassAddress #, void #* aSelectorAddress) ).
]

{ #category : 'runtime' }
LibraryObjectiveCRudesheim >> classOf: anObjectAddress [
	^ self
		ffiCall:	#( void #* object_getClass #(void #* anObjectAddress) ).
]

{ #category : 'runtime' }
LibraryObjectiveCRudesheim >> instanceMethodOf: aClassAddress
selector: aSelectorAddress [
	^ self
		ffiCall:	#( void #* class_getInstanceMethod #(void #* aClassAddress #, void #* aSelectorAddress) ).
]

{ #category : 'runtime' }
LibraryObjectiveCRudesheim >> lookupClass: aNameString [
	^ self
		ffiCall:	#( void #* objc_lookUpClass #(char #* aNameString) ).
]

{ #category : 'accessing - platform' }
LibraryObjectiveCRudesheim >> macLibraryName [
	^ 'libobjc.dylib'.
]

{ #category : 'runtime primitives' }
LibraryObjectiveCRudesheim >> nameAddressOfClass: aClassAddress [
	^ self
		ffiCall:	#( void #* class_getName #(void #* aClassAddress) ).
]

{ #category : 'runtime' }
LibraryObjectiveCRudesheim >> nameOfClass: aClassAddress [
	^
	(
		self
			nameAddressOfClass:	aClassAddress
	) utf8StringFromCString.
]

{ #category : 'class definition' }
LibraryObjectiveCRudesheim >> registerClassPair: aClassAddress [
	^ self
		ffiCall:	#( void objc_registerClassPair #(void #* aClassAddress) ).
]

{ #category : 'runtime' }
LibraryObjectiveCRudesheim >> registerSelector: aNameString [
	^ self
		ffiCall:	#( void #* sel_registerName #(char #* aNameString) ).
]

{ #category : 'runtime' }
LibraryObjectiveCRudesheim >> superclassOf: aClassAddress [
	^ self
		ffiCall:	#( void #* class_getSuperclass #(void #* aClassAddress) ).
]

{ #category : 'runtime primitives' }
LibraryObjectiveCRudesheim >> typeEncodingAddressOf: aMethodAddress [
	^ self
		ffiCall:	#( void #* method_getTypeEncoding #(void #* aMethodAddress) ).
]

{ #category : 'runtime' }
LibraryObjectiveCRudesheim >> typeEncodingOf: aMethodAddress [
	^
	(
		self
			typeEncodingAddressOf:	aMethodAddress
	) utf8StringFromCString.
]
