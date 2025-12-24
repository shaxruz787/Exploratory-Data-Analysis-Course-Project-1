## Exploratory Data Analysis - Course Project 1
# This repository contains solutions for Course Project 1.

## Files
# - plot1.R -> Histogram of Global Active Power
# - plot2.R -> Global Active Power vs Time
# - plot3.R -> Energy sub metering
# - plot4.R -> 2x2 panel plots

## Dataset
# Individual household electric power consumption dataset

data <- read.table("household_power_consumption.txt", header = TRUE,
                   sep = ";", na.strings = "?", stringsAsFactors = FALSE)
data$Date <- as.Date(data$Date, format="%d/%m/%Y")
filtered <- subset(data, Date == "2007-02-01" | Date == "2007-02-02")
filtered$Datetime <- as.POSIXct(
  paste(filtered$Date, filtered$Time))

png("plot1.png", width=480, height=480)
hist(filtered$Global_active_power,
     col="red",
     main="Global Active Power",
     xlab="Global Active Power (kilowatts)")
dev.off()

png("plot2.png", width = 480, height = 480)
plot(filtered$Datetime,
     filtered$Global_active_power,
     type = "l",
     xlab = "",
     ylab = "Global Active Power (kilowatts)")
dev.off()

png("plot3.png", width = 480, height = 480)
plot(filtered$Datetime,
     filtered$Sub_metering_1,
     type = "l",
     xlab = "",
     ylab = "Energy sub metering")
lines(filtered$Datetime, filtered$Sub_metering_2, col = "red")
lines(filtered$Datetime, filtered$Sub_metering_3, col = "blue")
legend("topright", 
       legend = c("Sub_metering_1", "Sub_metering_2", "Sub_metering_3"), 
       col = c("black", "red", "blue"),
       lty = 1)
dev.off()

png("plot4.png", width = 480, height = 480)
par(mfrow = c(2, 2))
plot(filtered$Datetime, filtered$Global_active_power, 
     type = "l", xlab = "", ylab = "Global Active Power")
plot(filtered$Datetime, filtered$Voltage, type = "l",
     xlab = "datetime", ylab = "Voltage")
plot(filtered$Datetime, filtered$Sub_metering_1,
     type = "l", xlab = "", ylab = "Energy sub metering")
lines(filtered$Datetime, filtered$Sub_metering_2, col = "red")
lines(filtered$Datetime, filtered$Sub_metering_3, col = "blue")
legend("topright", 
       legend = c("Sub_metering_1", "Sub_metering_2", "Sub_metering_3"), 
       col = c("black", "red", "blue"), lty = 1, bty = "n")
plot(filtered$Datetime, filtered$Global_reactive_power,
     type = "l", xlab = "datetime", ylab = "Global_reactive_power")
dev.off()
