$ErrorActionPreference = 'Stop'

$problems = @(
    @{ Number='1299'; Title='Replace Elements with Greatest Element on Right Side'; Folder='Arrays' }
    @{ Number='1217'; Title='Minimum Cost to Move Chips to The Same Position'; Folder='Math' }
    @{ Number='1021'; Title='Remove Outermost Parentheses'; Folder='Strings' }
    @{ Number='944'; Title='Delete Columns to Make Sorted'; Folder='Strings' }
    @{ Number='884'; Title='Uncommon Words from Two Sentences'; Folder='Strings' }
    @{ Number='1200'; Title='Minimum Absolute Difference'; Folder='Sorting' }
    @{ Number='1037'; Title='Valid Boomerang'; Folder='Math' }
    @{ Number='1122'; Title='Relative Sort Array'; Folder='Sorting' }
    @{ Number='999'; Title='Available Captures for Rook'; Folder='Arrays' }
    @{ Number='1030'; Title='Matrix Cells in Distance Order'; Folder='Matrix' }
    @{ Number='1672'; Title='Richest Customer Wealth'; Folder='Arrays' }
    @{ Number='717'; Title='1-bit and 2-bit Characters'; Folder='Arrays' }
    @{ Number='1051'; Title='Height Checker'; Folder='Sorting' }
    @{ Number='1252'; Title='Cells with Odd Values in a Matrix'; Folder='Matrix' }
    @{ Number='1207'; Title='Unique Number of Occurrences'; Folder='Hashing' }
    @{ Number='1128'; Title='Number of Equivalent Domino Pairs'; Folder='Hashing' }
    @{ Number='961'; Title='N-Repeated Element in Size 2N Array'; Folder='Hashing' }
    @{ Number='1002'; Title='Find Common Characters'; Folder='Hashing' }
    @{ Number='661'; Title='Image Smoother'; Folder='Matrix' }
    @{ Number='674'; Title='Longest Continuous Increasing Subsequence'; Folder='Arrays' }
    @{ Number='767'; Title='Reorganize String'; Folder='Heap' }
    @{ Number='824'; Title='Goat Latin'; Folder='Strings' }
    @{ Number='617'; Title='Merge Two Binary Trees'; Folder='Trees' }
    @{ Number='1480'; Title='Running Sum of 1d Array'; Folder='Arrays' }
    @{ Number='748'; Title='Shortest Completing Word'; Folder='Strings' }
    @{ Number='812'; Title='Largest Triangle Area'; Folder='Math' }
    @{ Number='908'; Title='Smallest Range I'; Folder='Arrays' }
    @{ Number='922'; Title='Sort Array By Parity II'; Folder='Sorting' }
    @{ Number='905'; Title='Sort Array By Parity'; Folder='Sorting' }
    @{ Number='594'; Title='Longest Harmonious Subsequence'; Folder='Hashing' }
    @{ Number='575'; Title='Distribute Candies'; Folder='Hashing' }
    @{ Number='566'; Title='Reshape the Matrix'; Folder='Matrix' }
    @{ Number='762'; Title='Prime Number of Set Bits in Binary Representation'; Folder='Bit-Manipulation' }
    @{ Number='771'; Title='Jewels and Stones'; Folder='Hashing' }
    @{ Number='35'; Title='Search Insert Position'; Folder='Binary-Search' }
    @{ Number='401'; Title='Binary Watch'; Folder='Bit-Manipulation' }
    @{ Number='1323'; Title='Maximum 69 Number'; Folder='Math' }
    @{ Number='2295'; Title='Replace Elements in an Array'; Folder='Arrays' }
    @{ Number='73'; Title='Set Matrix Zeroes'; Folder='Matrix' }
    @{ Number='867'; Title='Transpose Matrix'; Folder='Matrix' }
    @{ Number='942'; Title='DI String Match'; Folder='Strings' }
    @{ Number='589'; Title='N-ary Tree Preorder Traversal'; Folder='Trees' }
    @{ Number='58'; Title='Length of Last Word'; Folder='Strings' }
    @{ Number='929'; Title='Unique Email Addresses'; Folder='Strings' }
    @{ Number='832'; Title='Flipping an Image'; Folder='Matrix' }
    @{ Number='682'; Title='Baseball Game'; Folder='Stack' }
    @{ Number='7'; Title='Reverse Integer'; Folder='Math' }
    @{ Number='590'; Title='N-ary Tree Postorder Traversal'; Folder='Trees' }
    @{ Number='709'; Title='To Lower Case'; Folder='Strings' }
    @{ Number='1295'; Title='Find Numbers with Even Number of Digits'; Folder='Arrays' }
)

foreach ($problem in $problems) {
    $directory = Join-Path 'Python' $problem.Folder
    New-Item -ItemType Directory -Force -Path $directory | Out-Null

    $safeTitle = $problem.Title -replace '[^A-Za-z0-9 -]', ''
    $safeTitle = $safeTitle -replace '\s+', '-'

    $fileName = "$($problem.Number)-$safeTitle.py"
    $filePath = Join-Path $directory $fileName

    if (-not (Test-Path $filePath)) {
        New-Item -ItemType File -Path $filePath | Out-Null
        Write-Host "Created: $filePath"
    }
    else {
        Write-Host "Already exists, skipped: $filePath"
    }
}

Write-Host "Finished: processed 50 problems." -ForegroundColor Green