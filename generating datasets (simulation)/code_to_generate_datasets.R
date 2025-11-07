# simulating a dataset for SIR model
N<- 350
beta<- 0.7
gamma<- 0.2
S<- c()
I<- c()
R<- c()

S[1]<- N-1
I[1]<- 1
R[1]<- 0

for (j in 1:40) {
   S[j+1]<- S[j]-beta*S[j]*I[j]/N
   I[j+1]<- I[j]+beta*S[j]*I[j]/N-gamma*I[j]
   R[j+1]<- R[j]+gamma*I[j]
}

Day <- 0:40

sir_df <- data.frame(Day, S, I, R)
write_xlsx(sir_df, "C:/data_SIR.xlsx")

# simulating a dataset for SIDS model
N<- 350
beta<- 0.7
gamma<- 0.2
alpha<- 0.1
S<- c()
I<- c()
D<- c()

S[1]<- N-1
I[1]<- 1
D[1]<- 0

for (j in 1:40) {
  S[j+1]<- S[j]-beta*S[j]*I[j]/N + alpha*I[j]
  I[j+1]<- I[j]+beta*S[j]*I[j]/N-gamma*I[j]-alpha*I[j]
  D[j+1]<- D[j]+gamma*I[j]
}

Day <- 0:40

sir_df <- data.frame(Day, S, I, D)
write_xlsx(sir_df, "C:/data_SIDS.xlsx")

# simulating a dataset for SIDM model
N<- 350
beta<- 0.7
gamma<- 0.2
alpha<- 0.1
omega<- 0.1
S<- c()
I<- c()
D<- c()
M<- c()
S[1]<- N-1
I[1]<- 1
D[1]<- 0
M[1]<- 0
for (j in 1:40) {
  S[j+1]<- S[j]-beta*S[j]*I[j]/N+alpha*I[j]
  I[j+1]<- I[j]+beta*S[j]*I[j]/N-gamma*I[j]-alpha*I[j]-omega*I[j]
  D[j+1]<- D[j]+gamma*I[j]
  M[j+1]<- M[j]+omega*I[j]
}

Day <- 0:40

sir_df <- data.frame(Day, S, I, D, M)
write_xlsx(sir_df, "C:/data_SIDM.xlsx")


# simulating a dataset for SIRV model (full immunity)
N<- 350
beta<- 0.7
nu<- 0.05 #rate of vaccination
gamma<- 0.2
S<- c()
V<- c()
I<- c()
R<- c()

S[1]<- N-1
V[1]<- 0
I[1]<- 1
R[1]<- 0

for (j in 1:40) {
  S[j+1]<- S[j]-beta*S[j]*I[j]/N-nu*S[j]
  V[j+1]<- V[j]+nu*S[j]
  I[j+1]<- I[j]+beta*S[j]*I[j]/N-gamma*I[j]
  R[j+1]<- R[j]+gamma*I[j]
}

Day <- 0:40

sir_df <- data.frame(Day, S, V, I, R)
write_xlsx(sir_df, "C:/data_SIRV.xlsx")


# simulating SIRV model (partial immunity)
N<- 350
beta<- 0.7
nu<- 0.05 #rate of vaccination
gamma<- 0.2
epsilon<- 0.15 #vaccinated people's rate of infection
S<- c()
V<- c()
I<- c()
R<- c()

S[1]<- N-1
V[1]<- 0
I[1]<- 1
R[1]<- 0

for (j in 1:40) {
  S[j+1]<- S[j]-beta*S[j]*I[j]/N-nu*S[j]
  V[j+1]<- V[j]+nu*S[j]-epsilon*V[j]*I[j]/N
  I[j+1]<- I[j]+beta*S[j]*I[j]/N-gamma*I[j]+epsilon*V[j]*I[j]/N
  R[j+1]<- R[j]+gamma*I[j]
}

Day <- 0:40

sir_df <- data.frame(Day, S, V, I, R)
write_xlsx(sir_df, "C:/data_SVIRpartial.xlsx")
