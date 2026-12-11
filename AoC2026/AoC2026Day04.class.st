"
Day04 of Advent of Code 2026.
"
Class {
	#name : 'AoC2026Day04',
	#superclass : 'AoCBase',
	#category : 'AoC2026',
	#package : 'AoC2026'
}

{ #category : 'as yet unclassified' }
AoC2026Day04 >> findShortestPatternIn: line [

	| hit |
	hit := false.

	1 to: line size do: [ :p |
			hit ifFalse: [
					| cols ok |
					ok := true.
					cols := Dictionary new.
					1 to: line size do: [ :i |
							| col curVal storedVal |
							curVal := line at: i.
							curVal = $? ifFalse: [
									col := i - 1 \\ p.
									storedVal := cols at: col ifAbsent: [ nil ].
									(storedVal isNil or: [ storedVal = curVal ])
										ifTrue: [ cols at: col put: curVal ]
										ifFalse: [ ok := false ] ] ].
					ok ifTrue: [
							hit := true.
							^ p ] ] ].
	^ 0
]

{ #category : 'solving' }
AoC2026Day04 >> part1: lines [

	| instructions |
	instructions := OrderedCollection new.
	instructions addAll: (lines collect: [ :line |
				 | len |
				 len := self findShortestPatternIn: line.
				 len ]).

	^ instructions inject: 0 into: [ :acc :i | acc + i ]
]

{ #category : 'solving' }
AoC2026Day04 >> part2: lines [

	| longLine |
	longLine := String streamContents: [ :stream | lines do: [ :line | stream nextPutAll: line ] ].
	^ self findShortestPatternIn: longLine
]
