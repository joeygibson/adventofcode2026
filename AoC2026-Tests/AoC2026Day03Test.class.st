Class {
	#name : 'AoC2026Day03Test',
	#superclass : 'AoCBaseTest',
	#category : 'AoC2026-Tests',
	#package : 'AoC2026-Tests'
}

{ #category : 'setup' }
AoC2026Day03Test >> setUp [
	super setUp.
	self day: '03'.
	self path: '/Users/jgibson/Projects/adventofcode2026' asFileReference.

	inst := AoC2026Day03 new.
]

{ #category : 'executing' }
AoC2026Day03Test >> testPart1WithRealData [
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

	self assert: runResult answer equals: 347.

]

{ #category : 'executing' }
AoC2026Day03Test >> testPart1WithSample [
| runResult |

	runResult := self
		runPart: 1
		file: 'input2.txt'.

	Transcript
		show: 'part1WithSample: ';
		show: runResult milliseconds printString;
		show: ' ms; ';
		show: 'Answer: ';
		show: runResult answer printString;
		cr.

	self assert: runResult answer equals: 30.

]

{ #category : 'executing' }
AoC2026Day03Test >> testPart2WithRealData [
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

	self assert: runResult answer equals: 1579.

]

{ #category : 'executing' }
AoC2026Day03Test >> testPart2WithSample [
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

	self assert: runResult answer equals: 6.

]
