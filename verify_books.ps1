$baseUrl = "http://127.0.0.1:8000"

Write-Host "1. GET All Books"
$response = Invoke-RestMethod -Uri "$baseUrl/books" -Method Get
Write-Host ($response | ConvertTo-Json -Depth 2)

Write-Host "`n2. POST Create Book"
$newBook = @{ title = "New Book"; author = "New Author"; category = "fiction" }
$jsonBody = $newBook | ConvertTo-Json
try {
    $response = Invoke-RestMethod -Uri "$baseUrl/books/create_book" -Method Post -Body $jsonBody -ContentType "application/json"
    Write-Host "Response: $response"
} catch {
    Write-Host "Error creating book: $_"
}

Write-Host "`n3. GET Created Book"
try {
    $response = Invoke-RestMethod -Uri "$baseUrl/books/New%20Book" -Method Get
    Write-Host ($response | ConvertTo-Json)
} catch {
    Write-Host "Error getting book: $_"
}

Write-Host "`n4. PUT Update Book"
$updatedBook = @{ title = "New Book"; author = "Updated Author"; category = "fiction" }
$jsonBody = $updatedBook | ConvertTo-Json
try {
    $response = Invoke-RestMethod -Uri "$baseUrl/books/update_book" -Method Put -Body $jsonBody -ContentType "application/json"
    Write-Host "Response: $response"
} catch {
    Write-Host "Error updating book: $_"
}

Write-Host "`n5. GET Updated Book"
try {
    $response = Invoke-RestMethod -Uri "$baseUrl/books/New%20Book" -Method Get
    Write-Host ($response | ConvertTo-Json)
} catch {
    Write-Host "Error getting book: $_"
}

Write-Host "`n6. DELETE Book"
try {
    $response = Invoke-RestMethod -Uri "$baseUrl/books/delete_book/New%20Book" -Method Delete
    Write-Host "Response: $response"
} catch {
    Write-Host "Error deleting book: $_"
}

Write-Host "`n7. Verify Deletion (GET All)"
$response = Invoke-RestMethod -Uri "$baseUrl/books" -Method Get
Write-Host ($response | ConvertTo-Json -Depth 2)
