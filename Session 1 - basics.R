cats <- data.frame(coat = c('calico', 'black', 'tabby'),
                   weight = c(2.1, 5.0, 3.2),
                   likes_catnip = c(1,0,1))
write.csv(x = cats, file = 'processed_data/feline-data.csv')
read.csv(file = 'processed_data/feline-data.csv')
install.packages("ggplot2")
install.packages("dplyr")
install.packages("gapminder")
additional_cat <- data.frame(coat = 'tabby', weight = '2.3 or 2.4', likes_catnip=1)
cats2 <- rbind(cats, additional_cat)
cats2
list_example <- list(1, 'a', TRUE, 1+4i)
another_list <- list(title='numbers', numbers = 1:10, data = TRUE)
pizza_price <- c( pizzasubito = 5.64, pizzafresh = 6.60, callapizza = 4.50 )
names(cats)[2] <- 'weight_kg'
cats$likes_catnip <- as.logical(cats$likes_catnip)
matrix_example <- matrix(0, ncol = 6, nrow =3)
matrix_example
age <- c(2,3,5)
cats <- cbind(cats, age)
new_row <- list('tortoiseshell', 3.3, TRUE, 9)
cats <- rbind(cats, new_row)

gapminder <- read.csv('raw_data/gapminder_data.csv')
str(gapminder)
summary(gapminder)
ncol(gapminder)
nrow(gapminder)
length(unique(gapminder$country))
typeof(gapminder$country)
head(gapminder)
