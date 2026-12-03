"
Day02 of Advent of Code 2026.
"
Class {
	#name : 'AoC2026Day02',
	#superclass : 'AoCBase',
	#category : 'AoC2026',
	#package : 'AoC2026'
}

{ #category : 'as yet unclassified' }
AoC2026Day02 >> part1: lines [

	| waypoints program pos total |
	total := 0.
	waypoints := CyclicReader on: 'roygbv'.
	program := lines first asArray.
	pos := waypoints next.

	program do: [ :next |
			| steps |
			steps := 0.

			[ steps := steps + 1 ] doWhileFalse: [ waypoints next = next ].
			total := total + steps ].

	^ total
]

{ #category : 'as yet unclassified' }
AoC2026Day02 >> part2: lines [

	| waypoints program pos total |
	total := 0.
	waypoints := CyclicReader on: 'roygbv'.
	
	program := self rearrangeProgram: (lines first asArray).
	Transcript showCr: program.
	pos := waypoints next.

	program do: [ :next |
			| steps |
			steps := 0.

			[ steps := steps + 1 ] doWhileFalse: [ waypoints next = next ].
			total := total + steps ].

	^ total
]

{ #category : 'as yet unclassified' }
AoC2026Day02 >> rearrangeProgram: program [

	| weights |
	weights := {
		           ($r -> 6).
		           ($o -> 5).
		           ($y -> 4).
		           ($g -> 3).
		           ($b -> 2).
		           ($v -> 1) } asDictionary.

	^ program sorted: [ :a :b | (weights at: a) >= (weights at: b) ]
]
