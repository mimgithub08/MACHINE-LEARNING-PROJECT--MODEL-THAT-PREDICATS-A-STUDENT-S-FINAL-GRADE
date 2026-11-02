# 1) Read the raw lines and remove all stray quote characters
lines <- readLines("student-mat.csv", warn = FALSE)
lines <- gsub('"', "", lines, fixed = TRUE)

# 2) Parse: the separator is ';'
df <- read.csv(text = lines, sep = ";", quote = "",
               stringsAsFactors = FALSE, strip.white = TRUE)

# 3) Convert numeric columns to integers
numeric_cols <- c("age","Medu","Fedu","traveltime","studytime","failures","famrel",
                  "freetime","goout","Dalc","Walc","health","absences","G1","G2","G3")
df[numeric_cols] <- lapply(df[numeric_cols], as.integer)

# 4) Basic cleaning: remove duplicates and rows with missing values
df <- unique(df)
df <- na.omit(df)

# 5) Write to a new, properly structured comma-separated file
write.csv(df, "student-mat-clean.csv", row.names = FALSE, quote = FALSE)

# Check the result
str(df)
dim(df)   # should give 395 33