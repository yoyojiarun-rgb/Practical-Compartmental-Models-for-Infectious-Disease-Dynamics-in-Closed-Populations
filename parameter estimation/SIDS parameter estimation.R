library(readxl)
simdata <- read_excel("C:/data_SIDS.xlsx")
simdata$S.delta<- c(simdata$S[-1],0)-simdata$S
simdata$I.delta<- c(simdata$I[-1],0)-simdata$I
simdata$D.delta<- c(simdata$D[-1],0)-simdata$D
simdata<- simdata[-nrow(simdata),]

# regression using equation 1
for (j in 1:nrow(simdata)) {
  simdata$response.var[j] <- simdata$S.delta[j] / simdata$I[j]
}
N <- 350
reg<- glm(response.var ~ S, data=simdata)
reg.summary <- summary(reg)
print(beta.hatR<- -N*reg.summary$coefficients[2,1])
print(alpha.hatR <- reg.summary$coefficients[1,1])

# regression using equation 2
for (j in 1:nrow(simdata)) {
  simdata$response2.var[j] <- simdata$I.delta[j] / simdata$I[j]
}
N <- 350
reg2<- glm(response2.var ~ S, data=simdata)
reg2.summary <- summary(reg2)
print(beta2.hatR<- N*reg2.summary$coefficients[2,1])
print(gamma.hatMM_plus_alpha2.hatR <- -reg2.summary$coefficients[1,1])


#method of moments
for (j in 1:nrow(simdata)) {
  simdata$gamma.est[j]<- simdata$D.delta[j]/simdata$I[j]
}
print(gamma.hatMM<- mean(simdata$gamma.est))
#use gamma.hatMM to find alpha2.hatR
print(alpha2.hatR<- -reg2.summary$coefficients[1,1]-gamma.hatMM)
#use alpha.hatR and second equation to find gamma2.hatR
print(gamma2.hatR<- -reg2.summary$coefficients[1,1] - alpha.hatR)



