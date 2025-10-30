proc printMultiplicationTable() =
  echo "Multiplication Table (1-10):"
  echo ""
  for i in 1..10:
    for j in 1..10:
      let result = i * j
      stdout.write($result & "\t")
    echo ""

# Call the procedure to test it
printMultiplicationTable()