library(readxl)
sir_data <- read_excel("C:/data_SIRV.xlsx")

plot(sir_data$Day, sir_data$S, type = "l", col = "blue", lwd = 2,
     xlab = "Day", ylab = "Population", 
     main = "SIRV Model Over Time", ylim = c(0, max(sir_data$S)))

lines(sir_data$Day, sir_data$V, col = "purple", lwd = 2)
lines(sir_data$Day, sir_data$I, col = "red", lwd = 2)
lines(sir_data$Day, sir_data$R, col = "green", lwd = 2)

legend("topright", legend = c("Susceptible (S)", "Vaccinated (V)", "Infected (I)", "Removed (R)"),
       col = c("blue","purple", "red", "green"), lwd = 2)