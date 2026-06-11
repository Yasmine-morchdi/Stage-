
e1 <- rnorm(n = 10, mean = 0, sd = 1)

hist(e1, 
     main = "Taille = 10", 
     xlab = "Valeurs", 
     ylab = "Densité",
     prob = TRUE) 

curve(dnorm(x, mean = 0, sd = 1), 
      add = TRUE, col = "blue", lwd = 2)

lines(density(e1), 
      col = "red", lwd = 2, lty = 2)

e2 <- rnorm(n = 100, mean = 0, sd = 1)

hist(e2, 
     main = "Taille = 100", 
     xlab = "Valeurs", 
     ylab = "Densité",
     prob = TRUE) 

curve(dnorm(x, mean = 0, sd = 1), 
      add = TRUE, col = "blue", lwd = 2)

lines(density(e2),  lwd = 2, lty = 2)
e3<- rnorm(n = 1000, mean = 0, sd = 1)

hist(e3, 
     main = "Taille = 1000", 
     xlab = "Valeurs", 
     ylab = "Densité",
     prob = TRUE) 

curve(dnorm(x, mean = 0, sd = 1), 
      add = TRUE, lwd = 2)

lines(density(e3), 
      col = "red", lwd = 2, lty = 2)

