data("iris")

# plot()

plot(iris$Sepal.Length, iris$Petal.Width,
     xlab = "longueur",
     ylab = "largeur",
     col ="red",
     xlim = c(min(iris$Sepal.Length,iris$Petal.Length), max(iris$Sepal.Length,iris$Petal.Length)),
     ylim = c(min(iris$Sepal.Width,iris$Petal.Width), max(iris$Sepal.Width,iris$Petal.Width))
     )

lines(iris$Petal.Length, iris$Petal.Width, col="blue", type = "p", pch=22)
title(main = "longueur/ largeur")
legend(1,4.2, c('Sepale','Petale'),col = c("red","blue"), pch = 21:22)


# ggplot2
library(ggplot2)

g <- ggplot(iris, aes(x=Petal.Length, y=Petal.Width))
g <- g + geom_point()
g

















