# Module 2 Assignment - Step 6: unzip "Employee Profile.zip" and display the employee data (base R only)
# Author: Ugochukwu Osuji

zip_file <- "Employee Profile.zip"

tryCatch({
  files <- unzip(zip_file, exdir = "unzipped")   # extract and get the file paths
  for (f in files) {
    cat("\nEmployee details from:", basename(f), "\n")
    print(read.csv(f))
  }
}, warning = function(w) {
  cat("Could not unzip '", zip_file, "'. Run the Python notebook first.\n", sep = "")
}, error = function(e) {
  cat("Error:", conditionMessage(e), "\n")
})
