let values = @[1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11]
var sum = 0
for value in values:
  sum += value * value
if sum != 506:
  quit(1)
echo "WROS Nim sequence sum=", sum
