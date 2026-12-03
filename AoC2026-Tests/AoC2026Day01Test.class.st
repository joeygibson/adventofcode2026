Class {
	#name : 'AoC2026Day01Test',
	#superclass : 'AoCBaseTest',
	#category : 'AoC2026-Tests',
	#package : 'AoC2026-Tests'
}

{ #category : 'setup' }
AoC2026Day01Test >> setUp [
	super setUp.
	self day: '01'.
	self path: '/Users/jgibson/Projects/adventofcode2026' asFileReference.

	inst := AoC2026Day01 new.
]

{ #category : 'executing' }
AoC2026Day01Test >> testPart1WithRealData [
| runResult |

	runResult := self
		runPart: 1
		file: 'input1.txt'.

	Transcript
		show: 'part1WithRealData: ';
		show: runResult milliseconds printString;
		show: ' ms; ';
		show: 'Answer: ';
		show: runResult answer printString;
		cr.

	self assert: runResult answer equals: 26547168.

]

{ #category : 'executing' }
AoC2026Day01Test >> testPart1WithSample [
| runResult |

	runResult := self
		runPart: 1
		file: 'input0.txt'.

	Transcript
		show: 'part1WithSample: ';
		show: runResult milliseconds printString;
		show: ' ms; ';
		show: 'Answer: ';
		show: runResult answer printString;
		cr.

	self assert: runResult answer equals: 186276.

]

{ #category : 'executing' }
AoC2026Day01Test >> testPart2WithRealData [
| runResult |

	runResult := self
		runPart: 2
		file: 'input1.txt'.

	Transcript
		show: 'part2WithRealData: ';
		show: runResult milliseconds printString;
		show: ' ms; ';
		show: 'Answer: ';
		show: runResult answer printString;
		cr.

	self assert: runResult answer equals: 44242704.

]

{ #category : 'executing' }
AoC2026Day01Test >> testPart2WithSample [
| runResult |

	runResult := self
		runPart: 2
		file: 'input0.txt'.

	Transcript
		show: 'part2WithSample: ';
		show: runResult milliseconds printString;
		show: ' ms; ';
		show: 'Answer: ';
		show: runResult answer printString;
		cr.

	self assert: runResult answer equals: 193050.

]
