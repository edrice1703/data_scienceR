# lecture du fichier
fast_food <- read.csv2("ML/FastFoodRestaurants.csv", sep = ',')

# fastfood en tibble
library(dplyr)
fast_food_tibl <- as_tibble(fast_food)

# 05 villes avec le plus de fastfood
fast_food_tibl %>%
  group_by(city) %>%
  summarise(nb_fast_food = length(city)) %>%
  arrange(desc(nb_fast_food)) %>%
  head(n=5)
  
# fastfood les plus presents chez les 05
city_list <- fast_food_tibl %>%
  group_by(city) %>%
  summarise(nb_fast_food = length(city)) %>%
  arrange(desc(nb_fast_food)) %>%
  head(n=5) %>%
  pull(city)

fast_food_tibl %>%
  filter(city %in% city_list) %>%
  group_by(name) %>%
  summarise(nb_fast_food = length(name)) %>%
  arrange(desc(nb_fast_food))
  

# fastfood les plus presents aux USA
fast_food_tibl %>%
  group_by(name) %>%
  summarise(nb_fast_food = length(name), pourcentage_fast_food = (length(name)*100/10000)) %>%
  arrange(desc(nb_fast_food))


# mais c'est dans quelle vile de us 
fast_food_tibl %>%
  filter(name %in%  "McDonald's") %>%
  group_by(city) %>%
  summarise(nb_fast_food = length(city)) %>%
  arrange(desc(nb_fast_food))
  

# où se situe NY par rapport à ces villes
fast_food_tibl %>%
  group_by(city) %>%
  filter(city %in%  "New York") %>%
  summarise(nb_fast_food = length(city)) %>%
  arrange(desc(nb_fast_food))
  

# fastfood les plus presents a New York
fast_food_tibl %>%
  filter(city %in%  "New York") %>%
  group_by(name) %>%
  summarise(nb_fast_food = length(name), pourcentage_fast_food = (length(name)*100/10000)) %>%
  arrange(desc(nb_fast_food))




