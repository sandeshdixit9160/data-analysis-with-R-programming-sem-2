# Setup the corrected data frame
df <- data.frame(
  name = c("raj ", "amit", "neha", "raj", "amit"),
  marks = c("80", "90", "NA", "85", "90"),
  city = c("pune", "mumbi", "PUNE", "mumbai", "pune"),
  stringsAsFactors = FALSE
)

print("--- Original Data ---")
print(df)

# 1. Remove extra spaces & 2. Convert names to lowercase
df$name <- tolower(trimws(df$name))

# 3. Convert marks to numeric and handle missing values
df$marks <- as.numeric(df$marks)
df$marks[is.na(df$marks)] <- 0 

# 4. Standardize city name
df$city <- tolower(df$city)
df$city[df$city == "mumbi"] <- "mumbai"

# 6. Create a new column grade
df$grade <- ifelse(df$marks >= 85, "A", ifelse(df$marks >= 80, "B", "F"))

# 5. Filter students with marks greater than 80
df_cleaned <- df[df$marks > 80, ]

print("--- Cleaned and Filtered Data ---")
print(df_cleaned)