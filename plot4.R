data <- read.table(
  "household_power_consumption.txt",
  header = TRUE,
  sep = ";",
  na.strings = "?",
  stringsAsFactors = FALSE
)

data$Date <- as.Date(data$Date, format = "%d/%m/%Y")
data$DateTime <- strptime(
  paste(data$Date, data$Time),
  format = "%Y-%m-%d %H:%M:%S"
)

subsetData <- subset(
  data,
  Date == as.Date("2007-02-01") | Date == as.Date("2007-02-02")
)

png("plot4.png", width = 480, height = 480)

par(mfrow = c(2, 2))

plot(
  subsetData$DateTime,
  subsetData$Global_active_power,
  type = "l",
  xlab = "",
  ylab = "Global Active Power"
)

plot(
  subsetData$DateTime,
  subsetData$Voltage,
  type = "l",
  xlab = "datetime",
  ylab = "Voltage"
)

plot(
  subsetData$DateTime,
  subsetData$Sub_metering_1,
  type = "l",
  xlab = "",
  ylab = "Energy sub metering"
)
lines(subsetData$DateTime, subsetData$Sub_metering_2, col = "red")
lines(subsetData$DateTime, subsetData$Sub_metering_3, col = "blue")

legend(
  "topright",
  col = c("black", "red", "blue"),
  lty = 1,
  legend = c("Sub_metering_1", "Sub_metering_2", "Sub_metering_3"),
  bty = "n"
)

plot(
  subsetData$DateTime,
  subsetData$Global_reactive_power,
  type = "l",
  xlab = "datetime",
  ylab = "Global Reactive Power"
)

dev.off()

