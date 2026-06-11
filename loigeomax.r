set.seed(123)

g<-rgeom(100, 0.5)+1 #car R calcule que les échecs mais nous on calcule les echecs +1ere valeur de succès
head(g)
hist(g, 
     xlab = "Valeurs", 
     ylab = "Densité",
     prob = TRUE) 


lines(x = 0:max(g), y =dgeom(0:max(g), prob =0.5), 
      type = "b",   
      lwd = 2,
      pch = 16)
p<-100/sum(g)
head(p)

lines(x = 0:max(g), y =dgeom(0:max(g), prob =p), 
      type = "b",  
      col="red", 
      lwd = 2,
      pch = 16)



library(ggplot2)

set.seed(123)
g <- rgeom(100, 0.5) + 1
p <- 100 / sum(g)
nll <- function(prob, x) -sum(dgeom(x - 1, prob = prob, log = TRUE))
mopt <- optim(par = p, fn = nll, x = g, method = "L-BFGS-B", lower = 0.001, upper = 0.999)$par



ggplot(data=data.frame(g), aes(x =g)) +
  geom_histogram(aes(y = after_stat(density)), binwidth = 1, fill = "white", color = "black") +
  geom_line(data=df, aes(x = x, y = dgeom(1:max(g) - 1, prob = 0.5)), linewidth = 1) +
  geom_line(data=df, aes(x = x, y = dgeom(1:max(g) - 1, prob = p)), color = "red", linewidth = 1)+
  geom_line(data=df, aes(x = x, y = dgeom(1:max(g) - 1, prob = mopt)), color = "green", linewidth = 1, linetype = "dashed") +
  labs(x = "Valeurs", y = "Densité")




