library(dplyr)

features <- read.table("UCI HAR Dataset/features.txt", col.names = c("index", "feature_name"))
activities <- read.table("UCI HAR Dataset/activity_labels.txt", col.names = c("code", "activity"))

subject_train <- read.table("UCI HAR Dataset/train/subject_train.txt", col.names = "subject")
x_train <- read.table("UCI HAR Dataset/train/X_train.txt", col.names = features$feature_name)
y_train <- read.table("UCI HAR Dataset/train/y_train.txt", col.names = "code")

subject_test <- read.table("UCI HAR Dataset/test/subject_test.txt", col.names = "subject")
x_test <- read.table("UCI HAR Dataset/test/X_test.txt", col.names = features$feature_name)
y_test <- read.table("UCI HAR Dataset/test/y_test.txt", col.names = "code")

x_merged <- rbind(x_train, x_test)
y_merged <- rbind(y_train, y_test)
subject_merged <- rbind(subject_train, subject_test)
merged_data <- cbind(subject_merged, y_merged, x_merged)

mean_std_cols <- grep("mean\\(\\)|std\\(\\)", features$feature_name)
tidy_data <- merged_data[, c(1, 2, mean_std_cols + 2)]

tidy_data$code <- as.character(activities$activity[tidy_data$code])
names(tidy_data)[names(tidy_data) == "code"] <- "activity"

names(tidy_data) <- gsub("^t", "Time", names(tidy_data))
names(tidy_data) <- gsub("^f", "Frequency", names(tidy_data))
names(tidy_data) <- gsub("Acc", "Accelerometer", names(tidy_data))
names(tidy_data) <- gsub("Gyro", "Gyroscope", names(tidy_data))
names(tidy_data) <- gsub("Mag", "Magnitude", names(tidy_data))
names(tidy_data) <- gsub("BodyBody", "Body", names(tidy_data))
names(tidy_data) <- gsub("\\.mean\\.\\.\\.", "Mean", names(tidy_data))
names(tidy_data) <- gsub("\\.std\\.\\.\\.", "Std", names(tidy_data))
names(tidy_data) <- gsub("\\.mean\\.\\.", "Mean", names(tidy_data))
names(tidy_data) <- gsub("\\.std\\.\\.", "Std", names(tidy_data))

tidy_averages <- tidy_data %>%
  group_by(subject, activity) %>%
  summarise(across(everything(), mean), .groups = "drop")

write.table(tidy_averages, "tidy_averages.txt", row.names = FALSE)
