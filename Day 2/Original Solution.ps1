#get inputs from txt file and add them into array
$inputs = @(Get-Content -Path "C:\Users\jtiguila\Downloads\input2.txt" -Raw).ToCharArray()

#instantiate pointer array
$pointArr = @()

#iterate through inputs array and assign pointer value for characters
foreach ($input in $inputs)
{
	switch ($input) {
    	"r" {$pointArr += 6; break }
    	"o" {$pointArr += 1; break }
    	"y" {$pointArr += 2; break }
    	"g" {$pointArr += 3; break }
    	"b" {$pointArr += 4; break }
    	"v" {$pointArr += 5; break }
	}
}

#sort pointer array by descending for Part 2
$sorted = $pointArr | Sort-Object -Descending

#
# Function for calculating moves of robot
#
function Get-Count 
{
	param 
	(
		[char[]] $inputs
	)

	$count = 0

	$pointer = 0

	foreach ($input in $inputs)
	{
		#cases for r
		if ($pointer -eq 0 -and $input -eq 6)
		{
			$count = $count + 6
		}
		elseif ($pointer -eq 0 -and $input -eq 1)
		{
			$count = $count + 1
			$pointer = 1
		}
		elseif ($pointer -eq 0 -and $input -eq 2)
		{
			$count = $count + 2
			$pointer = 2
		}
		elseif ($pointer -eq 0 -and $input -eq 3)
		{
			$count = $count + 3
			$pointer = 3
		}
		elseif ($pointer -eq 0 -and $input -eq 4)
		{
			$count = $count + 4
			$pointer = 4
		}
		elseif ($pointer -eq 0 -and $input -eq 5)
		{
			$count = $count + 5
			$pointer = 5
		}
			
		#cases for o
		elseif ($pointer -eq 1 -and $input -eq 6)
		{
			$count = $count + 5
			$pointer = 0
				
		}
		elseif ($pointer -eq 1 -and $input -eq 1)
		{
			$count = $count + 6
		}
		elseif ($pointer -eq 1 -and $input -eq 2)
		{
			$count = $count + 1
			$pointer = 2
		}
		elseif ($pointer -eq 1 -and $input -eq 3)
		{
			$count = $count + 2
			$pointer = 3
		}
		elseif ($pointer -eq 1 -and $input -eq 4)
		{
			$count = $count + 3
			$pointer = 4
		}
		elseif ($pointer -eq 1 -and $input -eq 5)
		{
			$count = $count + 4
			$pointer = 5
		}
			
		#cases for y
		elseif ($pointer -eq 2 -and $input -eq 6)
		{
			$count = $count + 4
			$pointer = 0
		}
		elseif ($pointer -eq 2 -and $input -eq 1)
		{
			$count = $count + 5
			$pointer = 1
		}
		elseif ($pointer -eq 2 -and $input -eq 2)
		{
			$count = $count + 6
		}
		elseif ($pointer -eq 2 -and $input -eq 3)
		{
			$count = $count + 1
			$pointer = 3
		}
		elseif ($pointer -eq 2 -and $input -eq 4)
		{
			$count = $count + 2
			$pointer = 4
		}
		elseif ($pointer -eq 2 -and $input -eq 5)
		{
			$count = $count + 3
			$pointer = 5
		}
			
		#cases for g = 3
		elseif ($pointer -eq 3 -and $input -eq 6)
		{
			$count = $count + 3
			$pointer = 0
		}
		elseif ($pointer -eq 3 -and $input -eq 1)
		{
			$count = $count + 4
			$pointer = 1
		}
		elseif ($pointer -eq 3 -and $input -eq 2)
		{
			$count = $count + 5
			$pointer = 2
		}
		elseif ($pointer -eq 3 -and $input -eq 3)
		{
			$count = $count + 6
		}
		elseif ($pointer -eq 3 -and $input -eq 4)
		{
			$count = $count + 1
			$pointer = 4
		}
		elseif ($pointer -eq 3 -and $input -eq 5)
		{
			$count = $count + 2
			$pointer = 5
		}

		#cases for b = 4
		elseif ($pointer -eq 4 -and $input -eq 6)
		{
			$count = $count + 2
			$pointer = 0
		}
		elseif ($pointer -eq 4 -and $input -eq 1)
		{
			$count = $count + 3
			$pointer = 1
		}
		elseif ($pointer -eq 4 -and $input -eq 2)
		{
			$count = $count + 4
			$pointer = 2
		}
		elseif ($pointer -eq 4 -and $input -eq 3)
		{
			$count = $count + 5
			$pointer = 3
		}
		elseif ($pointer -eq 4 -and $input -eq 4)
		{
			$count = $count + 6
		}
		elseif ($pointer -eq 4 -and $input -eq "v")
		{
			$count = $count + 1
			$pointer = 5
		}

		#cases for v = 5
		elseif ($pointer -eq 5 -and $input -eq 6)
		{
			$count = $count + 1
			$pointer = 0
		}
		elseif ($pointer -eq 5 -and $input -eq 1)
		{
			$count = $count + 2
			$pointer = 1
		}
		elseif ($pointer -eq 5 -and $input -eq 2)
		{
			$count = $count + 3
			$pointer = 2
		}
		elseif ($pointer -eq 5 -and $input -eq 3)
		{
			$count = $count + 4
			$pointer = 3
		}
		elseif ($pointer -eq 5 -and $input -eq 4)
		{
			$count = $count + 5
			$pointer = 4
		}
		elseif ($pointer -eq 5 -and $input -eq 5)
		{
			$count = $count + 6
		}

	
	
	}

	#return count
	return [int]$count
}

#count for part 1
$regCount = Get-Count $pointArr
#cunt for part 2
$sortedCount = Get-Count $sorted

Write-Output ""
Write-Output "---Regular Count---" $regCount
Write-Output "---Sorted Count---" $sortedCount
