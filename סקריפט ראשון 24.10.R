#### R COURSE FOR BEGINNERS, WEEK 1, NIV SHOR, ID NUMBER 314874538 ####

# 1. define variables
subject_number = c(1, 2, 3, 4, 5, 6)
gender = c("female", "male", "male", "female", "male", "female")
age = c(17, 33, 24, 35.5, 21, 38)
depression = c(1, 1, 0, 0, 0, 1)

# 2. combine to data frame
df = data.frame(subject_number, gender, age, depression)

# 3. export to csv file
write.csv(df, "df.csv")

# 4. convert gender to factor
df$gender <- factor(df$gender)

# 5. create a new variable
df <- df |>
  mutate(adult = ifelse(age >= 18, TRUE, FALSE))

# 6. descriptive statistics
df |>
  summarise(
    mean_age = mean(age),
    sd_age = sd(age)
  )