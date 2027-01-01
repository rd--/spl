# spl/utilities

## check-case-sensitive-file-names.py

Read a directory name as the only argument.
Recursively descend into any sub-directories.
For each file, check if, within the current directory, it is unique, ignoring case.
Print the names of files that are not unique.

## check-commented-methods.py

Read a list of file names as arguments.
Check that the files do not contain lines of the form "\t" (tab) then "/*" then "\n" (new line).
Print the names of files that contain such entries.

## check-consecutive-newlines.py

Read a list of file names as arguments.
Check that each file specified is a text file,
and that it does not contain any three consecutive newlines.
That is there are no two empty lines next to each other.
Print the names of any files where this is not the case.

## check-doctest-prefixes.py

Read a list of file names as arguments.
Print any files that contain a line beginning ">>>" then "\t" (tab).
(The correct prefix is ">>> ", with the trailing space.)

## check-method-spacing.py

Read a list of file names as arguments.
Check that each file does not contain a line that ends with a close brace ("}")
followed by a line that beings with a single tab character
followed by either a letter or a open bracket ("[").
Print the names of any files where this is not the case,
and,
if a verbose flag is set,
also the line numbers where the condition does not hold.

## check-non-doctest-code-blocks.py

Read a list of file names as arguments.
Check that all code block are either documentation tests,
or have a property-list (attribute-list) section following the code-block indicator.

## check-reference-names.py

Read a list of file names as arguments.
Check that the first line of each file begins "# " followed by an allowed reference name form.

## check-text-encoding.py

Read a list of file names as arguments.
Check that each file is a valid Utf-8 file,
and would not be considered a binary file by git or emacs.

## print-categories-list.py

Read a list of file names as arguments.
Each file may contain a line beginning "Categories: " that is followed by a ", " separated list of items.
Determine the set of all such items, and print it, one item per line.

## renumber-image-identifiers.py

Read a list of file names as arguments.
A "code block" is a sequence of lines,
where the first line begins `~~~`,
followed by an optional "property list".
A "code block" ends with a line that contains only `~~~`.
A "property list" is a white space separated list of "properties".
A "property" is either a "key" by itself,
for instance `spl`,
or a "key value pair",
where the key and value are connected by an equals sign,
for instance `svg=A`.
An "image code block" is a code block where one of the property keys is an "image type key",
which may be either `svg` or `png`.
An "image identifier" is the value associated with the "image type key",
and may be either an upper case letter ("A-Z") or a decimal number ("001-999").
The paragraph immediately following an "image code block" is an "image reference".
An "image reference" is a single line that begins `![` and ends `-N.typ)`,
where `N` is an "image identifier" and `typ` is an "image type key".
The task of this program is to ensure that each "image code block" has a unique "image identifier",
and that these identifiers are given in sequence,
and to rewrite the image identifiers if necessary.
If there are 26 or fewer image code blocks then the identifiers should be the letters "A B C... Z",
else they should be the decimal integers "001 002 003 ... 999".
For each input file where the image identifiers are not already in sequence,
print the name of the file and rewrite only the image identifiers so that they are in sequence.
Does not edit any other aspect of the input file, it remains otherwise identical.

## rewrite-indented-to-fenced.hs

Rewrite indented code blocks to fenced code blocks.

## rewrite-supercollider-code-blocks.py

Read a list of file names as arguments.
Paragraphs are separated by blank lines.
A code block is a paragraph that starts and ends with the line "```".
A non-doctest code block is a code block where the second line does not begin ">>".
For each non-doctest code block replace the start and end lines with "~~~".
In addition, rewrite the start line to be "~~~spl syn=A" and increment A to B for each occurence within a file.

## rewrite-wordlist.py

The first argument gives the name of a file that defines a "word replacement list".
Each line of the file has two words, separated by a white space character.
The first item on each line is the old spelling of a particular word,
and the second item is the new spelling of that word.
The remaining arguments are target files which are to be processed using the word replacement list.
For each target file to be processed:
1. For each entry in the word replacement list,
   replace any "free-standing" occurences of the old spelling of that word with the new spelling.
   A word is "free-standing" if it is at the start of a line or is preceded by any kind of white space or a full stop "." or underscore "_",
   and if it is followed by any kind of white space or any kind of punctation or is at the end of a line.
   So "SinOsc" is free-standing in ".SinOsc(" and in " SinOsc/" but not in "/SinOsc" or "SinOscFb".
2. Replace each occurence of each word in each line,
   so if "SinOsc" is in the word list, the line "SinOsc(SinOsc(4, 401, 8), 0)" has two replacements,
   and if "SinOsc" and "XLine" are both in the word list, the line "SinOsc(XLine(4, 401, 8), 0)" has two replacements.
3. If the base name of the target file is one of the old spellings in the word list, rename the file to have the new spelling.
   So if "SinOsc" is an old spelling and "sinOsc" is the new spelling, a file named "Help/Reference/SinOsc.help.sl" would be renamed "Help/Reference/sinOsc.help.sl"
4. Print the name of each file which is edited.

## sort-guides.py

Read a list of file names as arguments.
For each file,
see if there is a line that begins "Guides: " and that is followed by a ", " separated list of phrases.
If there is, check if the phrases are sorted alphabetically.
For example "Guides: Integer Functions, Fration Functions" is sorted so that it is "Guides: Fraction Functions, Integer Functions".
If the phrases are not sorted, print the file name, sort them and update the file in place.

## sort-method-definitions.py

Read a list of file names as arguments.
Sort method blocks by name.
Check that each file follows the format:

1. Optional "Requires header", begins "/* Requires:", ends " */", followed by blank line.
2. One or more "Definition blocks", separated by blank lines.
3. Optional trailing text that begins "LibraryItem("

A "Definition block" is:

1. "Definition header", begins [A-Z@+], ends " {", followed by blank line.
2. Optional "Slot list", begins "\t| ", ends " |" or ">", followed by blank line.
3. Zero or more "Method blocks", separated by blank lines.

A "Method block" is:

1. "Method header", begins "\t\t", then "Method name", then " {", optional text ending " |".
2. Zero or more "Method body" lines, begin "\t\t\t".
3. "End method", begins "\t\t}"

A "Method name" is:

1. Taken from the beginning of its header line, up to " {".
2. If that segment is a list in square brackets, the first name is used as the sort key.

Sort the "Method blocks" by "Method name".
Does not change any other aspect of the structure.
Only rewrites files that are out of order.
Ignores files that begin "/* Meta:"

## sort-see-also.py

Accepts a list of file names as arguments.
For each file,
see if there is a line that begins "See also: " that is followed by a ", " separated list of tokens.
If there is, check if the tokens are sorted according to the rule:
tokens that are capitalised words first,
tokens consisting only of punctuation second,
un-capitalised words third.
Within each group sort lexicographically.
For example "See also: Integer, Float, -, +, plus, minus" is sorted so that it is "See also: Float, Integer, +, -, minus, plus".
If the tokens are not sorted, print the file name, sort them and update the file in place.

## spl-indent.hs

Accepts a list of file names as arguments.
Runs the Spl indent algorithm on each file in-place.
