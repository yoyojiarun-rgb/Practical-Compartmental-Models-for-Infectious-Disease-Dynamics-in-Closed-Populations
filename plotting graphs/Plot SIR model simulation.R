library(readxl)
sir_data <- read_excel("C:/data_SIR.xlsx")

plot(sir_data$Day, sir_data$S, type = "l", col = "blue", lwd = 2,
     xlab = "Day", ylab = "Population", 
     main = "SIR Model Over Time", ylim = c(0, max(sir_data$S)))


lines(sir_data$Day, sir_data$I, col = "red", lwd = 2)
lines(sir_data$Day, sir_data$R, col = "green", lwd = 2)


legend("right", legend = c("Susceptible (S)", "Infected (I)", "Removed (R)"),
       col = c("blue", "red", "green"), lwd = 2)

