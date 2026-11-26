library(dplyr)
library(ggplot2)
library(e1071)
library(plotly)
library(randomForest)
library(caret)

# --- variable sur R
c <- "hello world"
a <- 10
b <- 4

# --- opérateur
s <- a + b
p <- a * b
m <- 3%%2

# --- les vecteurs
vecteur <- c(2,1,3)
vecteur_char <- c("a",1,3)
class(vecteur)
class(vecteur_char)

# --- operation sur les vecteurs
vec1 <- seq(from=1 , to = 10)
vec2 <- rep(10 , times = 10)
vec3 <- seq(from = 10, to = 19)

vec1 <- vec1 + 1
vec1 + vec3

concatenation <- c(vec1, vec3)

# --- parcours avec les index
vec1[2] <- 0
vec1[1:3]
vec1[c(1,6,2)]

superieur <- vec1 > 8
vec1[superieur]

# --- fonction sur R (nb : aide ?mean)
mean(vec1)
length(vec1)
names(vec1) <- paste("valeur :" , vec1, sep = "")
sort(vec1)
?sort
sort(vec1, decreasing = TRUE)
rank(vec1)
sum(vec1)
min(vec1)
summary(vec1)

# --- pratique
etiquette <- c('a','b','c','d','e','f','g','h','i','j')
numero <- sample(0:length(etiquette),length(etiquette))
names(numero) <- etiquette
mean(numero)

etiquette_inf <- numero < 5
numero[etiquette_inf]


