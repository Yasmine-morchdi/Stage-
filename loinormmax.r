set.seed(123)

r<-rnorm(100, mean = 5, sd = 1)
hist(r, 
     xlab = "Valeurs", 
     ylab = "Densité",
     prob = TRUE)
curve(dnorm(x, mean = 5, sd = 1), 
      add = TRUE, col = "blue", lwd = 2)


p<-sum(r)/100
curve(dnorm(x, mean = p, sd = 1), 
      add = TRUE, col = "red", lwd = 2)


library(ggplot2)
df <- data.frame(Valeurs = r)

ggplot(df, aes(x = Valeurs)) +
  geom_histogram(aes(y = after_stat(density)), 
                 bins = 15,
                 fill = "white",
                 color = "black") +
  stat_function(fun = dnorm, 
                args = list(mean = 5, sd = 1), 
                color = "blue", 
                linewidth = 1) + 
  stat_function(fun = dnorm, 
                args = list(mean = p, sd = 1), 
                color = "red", 
                linewidth = 1) +
  labs(x = "Valeurs", y = "Densité")