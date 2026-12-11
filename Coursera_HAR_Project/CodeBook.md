# Code Book

## Source Data

The raw data comes from the **Human Activity Recognition Using Smartphones Dataset** (UCI Machine Learning Repository), collected from 30 volunteers wearing a waist-mounted smartphone (Samsung Galaxy S II) with embedded accelerometer and gyroscope sensors while performing six activities.

## Identifiers

* `subject`: Integer ID (`1` to `30`) identifying each study participant.
* `activity`: Character label identifying the recorded activity:
  * `WALKING`
  * `WALKING_UPSTAIRS`
  * `WALKING_DOWNSTAIRS`
  * `SITTING`
  * `STANDING`
  * `LAYING`

## Measurement Variables

Each remaining column (`66` variables total) represents the **mean value** (averaged per `subject` and `activity` combination) of a `mean()` or `std()` signal feature extracted from the UCI HAR dataset:

* **Domain prefix:** `Time` (time-domain signals) or `Frequency` (frequency-domain signals from Fast Fourier Transform).
* **Component & sensor:** `BodyAccelerometer`, `GravityAccelerometer`, `BodyGyroscope`, and `Magnitude` variants.
* **Statistic:** `Mean` (mean value) or `Std` (standard deviation).
* **Axis suffix (where applicable):** `X`, `Y`, or `Z`.

## Transformations Applied in `run_analysis.R`

* Combined `train` and `test` partitions into a single dataset.
* Filtered for features containing `mean()` or `std()`.
* Replaced numeric activity codes with descriptive activity names.
* Replaced shorthand prefixes and extra periods with readable camel-case names (`Time`, `Frequency`, `Accelerometer`, `Gyroscope`, `Magnitude`, `Mean`, `Std`).
* Aggregated observations by `subject` and `activity` using the arithmetic mean and exported `tidy_averages.txt` without row names.