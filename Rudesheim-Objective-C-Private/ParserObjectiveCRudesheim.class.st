Class {
	#name : 'ParserObjectiveCRudesheim',
	#superclass : 'Object',
	#instVars : [
		'stream'
	],
	#category : 'Rudesheim-Objective-C-Private-Signature',
	#package : 'Rudesheim-Objective-C-Private',
	#tag : 'Signature'
}

{ #category : 'instance creation' }
ParserObjectiveCRudesheim class >> parse: anEncodingString [
	^ self new
		stream:
		(
			ReadStream
				on:	anEncodingString
		);
		parse.
]

{ #category : 'skipping' }
ParserObjectiveCRudesheim >> isQualifier: aCharacterCharacter [
	^ 'rnNoORV'
		includes:	aCharacterCharacter.
]

{ #category : 'parsing' }
ParserObjectiveCRudesheim >> nextType [
	|
		character
		type
	|

	self skipQualifiers.
	character := self stream next.

	type :=
		Rudesheim ObjectiveC Type
			typeForEncoding:	character.

	self
		skipSuffixOf:	character.

	self skipOffset.
	^ type.
]

{ #category : 'parsing' }
ParserObjectiveCRudesheim >> parse [
	|
		types
	|

	types := OrderedCollection new.
	[
		self stream atEnd.
	]
		whileFalse:
		[
			types
				add:	self nextType.
		].

	^ types.
]

{ #category : 'skipping' }
ParserObjectiveCRudesheim >> skipBalanced [
	|
		depth
		character
	|

	depth := 1.
	[
		0 < depth.
	]
		whileTrue:
		[
			self stream atEnd
				ifTrue:
				[
					^ self.
				].

			character := self stream next.

			(
				'{(['
					includes:	character
			)
				ifTrue:
				[
					depth := depth + 1.
				].

			(
				'})]'
					includes:	character
			)
				ifTrue:
				[
					depth := depth - 1.
				].
		].
]

{ #category : 'skipping' }
ParserObjectiveCRudesheim >> skipObjectSuffix [
	self stream atEnd
		ifTrue:
		[
			^ self.
		].

	self stream peek = $?
		ifTrue:
		[
			^
			(
				Rudesheim ObjectiveC Error UnsupportedType
					encoding:	$?
			) signal.
		].

	self stream peek = $"
		ifFalse:
		[
			^ self.
		].

	self stream next.

	self stream
		upTo:	$".
]

{ #category : 'skipping' }
ParserObjectiveCRudesheim >> skipOffset [
	[
		self stream atEnd.
	]
		whileFalse:
		[
			self stream peek isDigit
				ifFalse:
				[
					^ self.
				].

			self stream next.
		].
]

{ #category : 'skipping' }
ParserObjectiveCRudesheim >> skipPointeeType [
	|
		character
	|

	self skipQualifiers.
	character := self stream next.

	(
		'{(['
			includes:	character
	)
		ifTrue:
		[
			^ self skipBalanced.
		].

	self
		skipSuffixOf:	character.
]

{ #category : 'skipping' }
ParserObjectiveCRudesheim >> skipQualifiers [
	[
		self stream atEnd.
	]
		whileFalse:
		[
			(
				self
					isQualifier:	self stream peek
			)
				ifFalse:
				[
					^ self.
				].

			self stream next.
		].
]

{ #category : 'skipping' }
ParserObjectiveCRudesheim >> skipSuffixOf: aCharacterCharacter [
	aCharacterCharacter = $@
		ifTrue:
		[
			^ self skipObjectSuffix.
		].

	aCharacterCharacter = $^
		ifTrue:
		[
			^ self skipPointeeType.
		].

	^ self.
]

{ #category : 'accessing' }
ParserObjectiveCRudesheim >> stream [
	^ stream.
]

{ #category : 'accessing' }
ParserObjectiveCRudesheim >> stream: aStreamReadStream [
	stream := aStreamReadStream assertNotNilRudesheim.
]
