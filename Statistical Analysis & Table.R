# 0. Create the corrected dataset
data <- data.frame(
  gender = c("male", "female", "male", "female", "male", "female"),
  purchase = c("yes", "no", "yes", "yes", "no", "yes"), # Added missing comma
  amount = c(5000, 7000, 8000, 6000, 4000, 9000)       # Changed C to c
)

# Task 1: Calculate mean and median of amount 

mean_amount <- mean(data$amount)
median_amount <- median(data$amount)

cat("--- Task 1: Summary Statistics ---\n")
cat("Mean Amount:  ", mean_amount, "\n")
cat("Median Amount:", median_amount, "\n\n")


# Task 2: Create a frequency table for gender

gender_freq <- table(data$gender)

cat("--- Task 2: Frequency Table for Gender ---\n")
print(gender_freq)
cat("\n")

# Task 3: Create a cross-tabulation of gender and purchase

cross_tab <- table(data$gender, data$purchase)

cat("--- Task 3: Cross-tabulation (Gender vs Purchase) ---\n")
print(cross_tab)
cat("\n")


# Task 4: Find total purchase amount by gender

total_by_gender <- aggregate(amount ~ gender, data = data, FUN = sum)

cat("--- Task 4: Total Purchase Amount by Gender ---\n")
print(total_by_gender)
cat("\n")

# Task 5: Count number of 'yes' purchases

yes_count <- sum(data$purchase == "yes")

cat("--- Task 5: Count of 'Yes' Purchases ---\n")
cat("Total 'yes' purchases:", yes_count, "\n")