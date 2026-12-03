"
Day01 of Advent of Code 2026.
"
Class {
	#name : 'AoC2026Day01',
	#superclass : 'AoCBase',
	#category : 'AoC2026',
	#package : 'AoC2026'
}

{ #category : 'as yet unclassified' }
AoC2026Day01 >> part1: lines [
	| bag  values |
	
	bag := Bag withAll: lines.
	values := (bag sortedCounts takeFirst: 3) collect: [ :item | item value asInteger ].
	^values inject: 1 into: [ :a :b | a * b ]
	
]

{ #category : 'as yet unclassified' }
AoC2026Day01 >> part2: lines [
	| bag  values |
	
	bag := Bag withAll: lines.
	values := (bag sortedCounts reverse takeFirst: 3) collect: [ :item | item value asInteger ].
	^values inject: 1 into: [ :a :b | a * b ]
	
]
