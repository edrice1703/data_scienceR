notes <- sample(1:20, 15)
notes[3] <- 15
matrix(notes, ncol = 3, nrow = 5) # par defaut , on remplit par ligne
matrix(notes, ncol = 3, nrow = 5 , byrow = T)

# --- matrice de caractere
l <- c("a","b","c","d","e")
note_2 <- c(sample(1:20,10), l)
matrix(note_2, ncol = 3, nrow = 5)

# --- colsName et rowsName
note_eleves <- matrix(notes, ncol = 3, nrow = 5)
colnames(note_eleves) <- c('SVT','Math','PC')
rownames(note_eleves) <- c('Toto','JOHN','Steph','LOLA','jojo')

#--- parcourir les matrices mat[lignes, colonnes]
note_eleves[1,]
note_eleves[,1]
note_eleves[1,2]
note_eleves[1,c(2,3)]
note_eleves[1, 2:3]

note_eleves['Toto',]
note_eleves['Toto','PC']
note_eleves[c('Steph','jojo'),'SVT']

# --- modifier matrice
note_eleves[c('Steph','jojo'),'Math'] <- c(15,10)

# --- operation
colSums(note_eleves)
rowSums(note_eleves)

colMeans(note_eleves)
rowMeans(note_eleves)







