# Rudesheim Objective-C for Pharo

[![Unit Tests](https://github.com/devid-rudesheim/Objective-C-Rudesheim-Pharo/actions/workflows/tests.yml/badge.svg)](https://github.com/devid-rudesheim/Objective-C-Rudesheim-Pharo/actions/workflows/tests.yml)

[![Pharo 13](https://img.shields.io/badge/Pharo-13-informational)](https://pharo.org)

> **Note:** macOS only (uses `libobjc.dylib` through ThreadedFFI). The package is a work in progress.

Rudesheim Objective-C is a generic Objective-C bridge for Pharo. Objective-C classes and objects are used as
ordinary Smalltalk objects: an unknown message is looked up in the Objective-C runtime, its type encoding is parsed
into type objects, a real Smalltalk method is generated on a per-class interface class, and the send is repeated.
Arguments are converted by double dispatch before the call, so a wrong argument raises a Pharo exception instead of
crashing the VM.

## Installation

```smalltalk
Metacello new
	baseline: 'RudesheimObjectiveC';
	repository: 'github://devid-rudesheim/Objective-C-Rudesheim-Pharo:develop';
	load
```

## Usage

```smalltalk
| number |
number := (Rudesheim ObjectiveC Class named: 'NSNumber') numberWithDouble: 3.5.
number doubleValue. "=> 3.5"
```

## Not supported yet

- Struct types (`NSRect`, ...) and blocks (`@?`).
- Registering new Objective-C classes from Smalltalk is untested.
- Reference-count management (retain/release/autorelease) is left to the caller.
