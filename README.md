# Wordle Solver using Perl

A simple command-line **Wordle Solver written in Perl**.

The program helps solve a Wordle puzzle by taking the feedback from each guess and progressively reducing the list of possible words.

## Features

* Reads a list of 5-letter words from `wordlist.txt`
* Uses two initial guesses:

  * `crane`
  * `sloth`
* Accepts Wordle-style feedback from the user
* Filters possible words based on the feedback
* Handles:

  * **Green (`G`)** — correct letter in the correct position
  * **Yellow (`Y`)** — correct letter in the wrong position
  * **Underscore (`_`)** — letter is not present
* Automatically suggests subsequent guesses
* Uses letter-frequency scoring to select a good next guess
* Supports up to **6 attempts**

## Project Structure
```text
Wordle-Solver/
│
├── hi2.pl
├── wordlist.txt
└── README.md
```

### `hi2.pl`
The main Perl program containing the Wordle-solving logic.

### `wordlist.txt`
Contains the list of possible 5-letter words used by the solver.

## Feedback Format

| Character | Meaning                             |
| --------- | ----------------------------------- |
| `G`       | Correct letter and correct position |
| `Y`       | Correct letter but wrong position   |
| `_`       | Letter is not present               |

The feedback must contain exactly **5 characters** using only `G`, `Y`, and `_`.


## Running the Solver

Keep both files in the same directory:
hi2.pl
wordlist.txt


Run the program using:
perl hi2.pl


The program will display the current guess and ask you to enter the feedback received from Wordle.

Example:

```text
Try 1: Your Guess is: crane
Enter feedback (use G,Y,_): _____

Try 2: Your Guess is: sloth
Enter feedback (use G,Y,_): __Y__

Try 3: Your Guess is: ...
Enter feedback (use G,Y,_): ...
```

## Algorithm

The solver uses:

* **Word list filtering** to eliminate words that do not match the feedback.
* **Letter-frequency scoring** to select a useful next guess from the remaining candidates.
* A maximum of **6 attempts**, following the standard Wordle limit.


## Technologies Used

* Language: Perl
* Interface: Command Line
* Algorithm: Word filtering + letter-frequency scoring




