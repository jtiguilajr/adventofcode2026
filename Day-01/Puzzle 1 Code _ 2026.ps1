# Instantiate empty hashtable
$hashcount = @{}

# Build frequency table from input file
foreach ($id in Get-Content "...path...") 
{

    # Convert string to integer
    $id = [int]$id

    # Increment the count for this ID
    $hashcount[$id]++
}

# PART 1
# Sort by frequency in descending order and grab the first 3
$topThree = $hashcount.GetEnumerator() |
    Sort-Object Value -Descending |
    Select-Object -First 3

# Get the ID (Key) from each entry
$topnums = $topThree.Key

# Multiply the three IDs
$product1 = $topnums[0] * $topnums[1] * $topnums[2]

# Print Part 1 answer
$product1


# PART 2
# Sort by frequency in ascending order and grab the first 3
$botThree = $hashcount.GetEnumerator() |
    Sort-Object Value |
    Select-Object -First 3

# Get the ID (Key) from each entry
$botnums = $botThree.Key

# Multiply the three IDs
$product2 = $botnums[0] * $botnums[1] * $botnums[2]

# Print Part 2 answer
$product2
