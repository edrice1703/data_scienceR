#---- 1 : fonction apply
data("iris")
apply(iris[,-5], 2, mean)
apply(iris[,-5], 2 , summary)

nb_sup_5 <- function(vec){
  length(vec[vec > 5])
}
apply(iris[,-5], 2, nb_sup_5)

#--- 2 : by() et aggregate()
by(iris,iris$Species,summary)
by(iris[,-5],iris$Species,cor)

aggregate(iris[,-5], as.data.frame(iris$Species), mean)

#--- 3 : dplyr() tibble
library(dplyr)
iris_data <- as_tibble(iris)
select(iris_data, Sepal.Length , Petal.Length, Species)
select(iris_data, Sepal.Length : Petal.Length)
select(iris_data, -Species)

select(iris_data, starts_with("Petal"))
select(iris_data, -starts_with("Sepal"))
select(iris_data, ends_with("Length"))

select(iris, contains("al"))


#--- 4 : filter()
filter(iris_data, Sepal.Length >= 5, Sepal.Width >= 2)
filter(iris_data, between(Sepal.Length, 4,7))
filter(iris_data, Species == "setosa")
filter(iris_data, Species != "setosa")
filter(iris_data, Species %in% c("setosa","versicolor"))
filter(iris_data, (Species == "setosa" | Species == "versicolor"))

filter_all(iris_data[, -5], any_vars(. > 5)) # au moins une variable > 5
filter_all(iris_data[, -5], all_vars(. > 2)) # toutes les  variables > 2


#--- 5 : operateur pipe %>%
iris_data %>%
  select(Sepal.Length, Petal.Length, Species)

iris_data %>%
  select(-Species) %>%
  filter_all(all_vars(. > 2))

#--- 6 : arrange()
iris_data %>%
  arrange(Sepal.Length)

iris_data %>%
  arrange(desc(Sepal.Length))  

iris_data %>%
  arrange(Sepal.Length, Sepal.Width)

iris_data %>%
  select(Petal.Length, Petal.Width, Species) %>%
  filter(Species == "setosa") %>%
  arrange(Petal.Length, Petal.Width)


#--- 7 : summarise (resumé statistique)

iris_data %>%
  summarise(moyenne_taille_petal = mean(Petal.Length))

iris_data %>%
  summarise(moyenn_taille_petal = mean(Petal.Length),
            minimum_taille_petal = min(Petal.Length),
            maximum_taille_petal = max(Petal.Length),
            total = n()
            )

#--- 8 : group_By()
iris_data %>%
  group_by(Species) %>%
  summarise(
    moyenn_taille_petal = mean(Petal.Length),
    minimum_taille_petal = min(Petal.Length),
    maximum_taille_petal = max(Petal.Length),
    total = n()
  )

iris_data %>%
  group_by(Species) %>%
  filter(Petal.Length > 5) %>%
  summarise(n())
  

#--- 9 : mutate()
iris_data %>%
  mutate(
    diff_len_width_petal = abs(Petal.Length - Petal.Width),
    diff_len_width_sepal = abs(Sepal.Length - Sepal.Width)
  )


iris_data %>%
  mutate(
    Species = NULL
  )


iris_data %>%
  mutate(
    Sepal.Length = Sepal.Length * 2
  )











