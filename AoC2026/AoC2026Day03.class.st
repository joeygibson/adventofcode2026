"
Day03 of Advent of Code 2026.
"
Class {
	#name : 'AoC2026Day03',
	#superclass : 'AoCBase',
	#category : 'AoC2026',
	#package : 'AoC2026'
}

{ #category : 'solving' }
AoC2026Day03 >> part1: lines [

	| grid squares |
	grid := Set new.
	squares := 0.

	lines doWithIndex: [ :row :ri | row doWithIndex: [ :col :ci | col = $# ifTrue: [ grid add: ci @ ri ] ] ].

	grid do: [ :a |
			grid do: [ :b |
					a = b ifFalse: [
							| v rot c d |
							v := b - a.
							(v x = 0 or: v y = 0) ifTrue: [
									rot := v y negated @ v x.
									c := b + rot.
									d := a + rot.

									((grid includes: c) and: [ grid includes: d ]) ifTrue: [ squares := squares + 1 ] ] ] ] ].

	^ squares / 4
]

{ #category : 'solving' }
AoC2026Day03 >> part2: lines [

	| grid squares |
	grid := Set new.
	squares := 0.

	lines doWithIndex: [ :row :ri | row doWithIndex: [ :col :ci | col = $# ifTrue: [ grid add: ci @ ri ] ] ].

	grid do: [ :a |
			grid do: [ :b |
					a = b ifFalse: [
							| v rot c d |
							v := b - a.
							rot := v y negated @ v x.
							c := b + rot.
							d := a + rot.

							((grid includes: c) and: [ grid includes: d ]) ifTrue: [ squares := squares + 1 ] ] ] ].

	^ squares / 4
]
