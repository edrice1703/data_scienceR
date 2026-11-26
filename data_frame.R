df <- data.frame(c(18,54,20,26),c(56,60,75,62),c('M','F','M','F'),c(T,T,F,T))
colnames(df) <- c('Age','Poids','Sex','Est_actif')
rownames(df) <- c('John','Lucas','Cloe','Zozo')
df

# --- importation de donnée
iris <- read.table("ML/iris.csv",header = T, sep = ',')
iris <- read.table("ML/iris.csv",header = T, sep = ',',row.names = 1)
iris <- read.csv("ML/iris.csv")

# --- exportation
write.table(iris, file='ML/iris_export.csv',sep = ",")
write.csv(iris, file='ML/iris_export2.csv')

save(iris, file='iris_.Rdata')
load("iris_.Rdata")

# --- acces element
iris[3,c(1:3)]
head(iris[c(4,60,70),c(1:3)])
iris[c(4,60,70),c("Sepal.Length","Sepal.Width")]
head(iris$Species)

# --- sous ensemble de dataframe
iris[which(iris$Species =="setosa"),] # - 1
iris[which((iris$Species =="setosa") & (iris$Petal.Length == 1.4)),]  

setosa <- iris[iris$Species == "setosa",] # - 2
iris[iris$Species %in% c('setosa'),] # - 3
subset(iris, Species=="setosa" & Petal.Length == 1.4) # - 4
subset(iris, Species=="setosa" & Petal.Length == 1.4 , select = c("Petal.Length")) # - 4

write.csv(setosa, file="ML/export/setosa.csv")
save(setosa,file = "ML/export/setosa.Rdata")

# --- exercice 
colnames(iris) <- c('Longueur Sepale','Largeur Sepale','Longueur Petale','Largeur Petale','Especes')
rownames(iris) <- paste("iris_", rownames(iris), sep = "")
iris$Especes <- factor(iris$Especes)
summary(iris)
min(iris[iris$Especes == "setosa",3])


df_quantitative <-iris[,c(1:4)]
df_qualitative <- as.data.frame(iris[,5])
colnames(df_qualitative) <- "Especes"
rownames(df_qualitative) <- paste("iris_", sep = "",rownames(df_qualitative))

iris_complet <- merge(df_quantitative, df_qualitative, by = 'row.names')
rownames(iris_complet) <- iris_complet[,1]
iris_complet <- iris_complet[,-1]
