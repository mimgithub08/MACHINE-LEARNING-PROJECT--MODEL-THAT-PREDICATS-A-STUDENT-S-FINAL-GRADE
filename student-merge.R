
# 1. Read the original CSV file
student_mat <- read.csv(
  "student-mat.csv",
  sep = ";",
  header = TRUE,
  quote = "",
  fill = TRUE,
  stringsAsFactors = FALSE
)

# 2. Clean quotation marks
student_mat[] <- lapply(student_mat, function(x) {
  if (is.character(x)) {
    gsub('"', '', x)
  } else {
    x
  }
})

data <- student_mat[, c("age", "studytime", "failures", "absences", "G1", "G2", "G3")]

# 4. Save the cleaned data into a new CSV file
write.csv(
  data,
  "student-cleaned.csv",
  row.names = FALSE
)


