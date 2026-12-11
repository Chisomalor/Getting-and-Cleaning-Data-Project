# Getting and Cleaning Data — Course Project

This repository contains the script and documentation used to process the Human Activity Recognition Using Smartphones (UCI HAR) dataset into a clean, averaged tidy dataset (`tidy_averages.txt`).

## Repository Files

* `run_analysis.R`: R script that loads, merges, cleans, and summarizes the UCI HAR dataset into `tidy_averages.txt`.
* `tidy_averages.txt`: Tidy dataset containing the average of each selected mean and standard deviation measurement for every subject and activity (`180` rows by `68` columns).
* `CodeBook.md`: Reference describing the source data, cleaning transformations, and output variables.
* `README.md`: Overview of the project files and processing steps.

## How `run_analysis.R` Works

1. **Load and merge datasets:** Reads the training and test feature sets (`X_train.txt`, `X_test.txt`), activity labels (`y_train.txt`, `y_test.txt`), and subject identifiers (`subject_train.txt`, `subject_test.txt`), along with `features.txt` and `activity_labels.txt`, then combines rows (`rbind`) and columns (`cbind`).
2. **Extract mean and standard deviation measurements:** Selects `subject`, `activity`, and columns matching `mean()` or `std()` features.
3. **Apply descriptive activity names:** Maps numeric activity codes (`1`–`6`) to human-readable activity labels from `activity_labels.txt` (`WALKING`, `WALKING_UPSTAIRS`, `WALKING_DOWNSTAIRS`, `SITTING`, `STANDING`, `LAYING`).
4. **Clean variable names:** Expands abbreviations (`t` to `Time`, `f` to `Frequency`, `Acc` to `Accelerometer`, `Gyro` to `Gyroscope`, `Mag` to `Magnitude`, `BodyBody` to `Body`) and standardizes `Mean` and `Std` labels.
5. **Create independent tidy summary dataset:** Groups by `subject` and `activity`, computes the mean for each measurement column (`180` subject-activity pairs across `30` subjects and `6` activities), and writes `tidy_averages.txt` with `row.names = FALSE`.