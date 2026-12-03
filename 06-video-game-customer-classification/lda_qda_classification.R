# Video game store - predict the type of purchase with QDA and LDA
# A = no purchase, B = purchase under $3,000, C = purchase over $3,000

library(readxl)
library(dplyr)
library(caret)
library(MASS)
library(klaR)

Videojuegos <- read_excel("data/videojuegos.xlsx")
head(Videojuegos)

# % of each type of purchase
prop.table(table(Videojuegos$Compra)) * 100

Videojuegos$Compra <- ifelse(Videojuegos$Compra == "No hubo compras", "A", Videojuegos$Compra)
Videojuegos$Compra <- ifelse(Videojuegos$Compra == "Compra menos de 3000", "B", Videojuegos$Compra)
Videojuegos$Compra <- ifelse(Videojuegos$Compra == "Compra mas de 3000", "C", Videojuegos$Compra)
Videojuegos$Compra <- factor(Videojuegos$Compra)

# 80% train, 20% test
set.seed(7)
training <- createDataPartition(Videojuegos$Compra, p = 0.80, list = FALSE)
train.data <- Videojuegos[training, ]
test.data <- Videojuegos[-training, ]

# center and scale with the training data
preproc.param <- train.data %>% preProcess(method = c("center", "scale"))
train.transformed <- predict(preproc.param, newdata = train.data)
test.transformed <- predict(preproc.param, newdata = test.data)

modelqda <- qda(Compra ~ ., data = train.transformed)
modelqda
modelLda <- lda(Compra ~ ., data = train.transformed)
modelLda

partimat(Compra ~ Edad + Celular + Genero + Comprador_Previo,
         data = Videojuegos, method = "qda")
partimat(Compra ~ Edad + Celular + Genero + Comprador_Previo,
         data = Videojuegos, method = "lda")

predictionsqda <- modelqda %>% predict(test.transformed)
predictionslda <- modelLda %>% predict(test.transformed)

# accuracy
mean(predictionsqda$class == test.transformed$Compra)
mean(predictionslda$class == test.transformed$Compra)

# if we always predicted "no purchase"
mean(test.transformed$Compra == "A")

confusionMatrix(predictionsqda$class, test.transformed$Compra)
