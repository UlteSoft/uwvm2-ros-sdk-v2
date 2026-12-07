## Exercise value arguments and string results across Nim's formatting routines.
var letters = newSeq[char](3)
letters[0] = 'A'
letters[1] = 'z'
letters[2] = '0'
let numbers = @[23, 45]

let charactersText = $letters
let numbersText = $numbers
doAssert charactersText == "@['A', 'z', '0']"
doAssert numbersText == "@[23, 45]"
doAssert letters == @['A', 'z', '0']
doAssert numbers == @[23, 45]
echo "bytes=", ord(letters[0]), ",", ord(letters[1]), ",", ord(letters[2])
echo "chars=", charactersText
echo "numbers=", numbersText
