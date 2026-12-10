# lasso-ridge.R
# STAT 172 Final Project
# 2026 Stack Overflow Developer Survey on AI Usage
# Copyright (c) 2026 Louie Bloomberg
# SPDX-License-Identifier: GPL-3.0-only

lr_mle <- glm(ai_bin ~ ., 
              data = train_glm.df, #using train_glm
              family = binomial(link = "logit")) #our response is binary

# coefficients are here
lr_ml_coefs <- coef(lr_mle)

# The GLM has complete separation! But no worries that will get fixed with
# penalized regression!

# First, we need to prepare for this. Let's create the x matrices we need
x.train <- model.matrix(ai_bin ~ ., data = train_glm.df)[,-1]
x.test <- model.matrix(ai_bin ~ ., data = test_glm.df)[,-1]

# Now the Y vectors
y.train <- as.vector(train_glm.df$ai_bin)
y.test <- as.vector(test_glm.df$ai_bin)

# Now let's create our Cross Validations
#NOW, we're ready to use cross validation to estimate our ridge/lasso models
lr_lasso_cv <- cv.glmnet(x.train, #training MATRIX
                         y.train, #y VECTOR
                         family = binomial(link="logit"),#logistic regression
                         alpha = 1)#this fits a lasso (rather than ridge)

lr_ridge_cv <- cv.glmnet(x.train, #training MATRIX
                         y.train, #y VECTOR
                         family = binomial(link="logit"),#logistic regression
                         alpha = 0)#this fits a ridge (rather than lasso)

plot(lr_lasso_cv, sign.lambda = 1, main = "Lasso CV")
plot(lr_ridge_cv, sign.lambda = 1, main = "Ridge CV")


# automatically grab the best lambdas
best_lasso_lambda <- lr_lasso_cv$lambda.min
best_ridge_lambda <- lr_ridge_cv$lambda.min


# Let's fit our final lasso and ridge models
final_lasso <- glmnet(x.train, 
                      y.train,
                      family = binomial(link="logit"),
                      alpha = 1,
                      lambda = best_lasso_lambda) #our tuned lambda from cv

final_ridge <- glmnet(x.train, 
                      y.train, 
                      family = binomial(link="logit"),
                      alpha = 0,
                      lambda = best_ridge_lambda) #our tuned lambda from cv

# Let's check them against our MLE model
test.df.preds <- test_glm.df |> 
  mutate(mle_pred = predict(lr_mle, test_glm.df, type = "response"),
         lasso_pred = predict(final_lasso, x.test, type="response")[,1],
         ridge_pred = predict(final_ridge, x.test, type="response")[,1])


mle_rocCurve <- roc(response = as.factor(test.df.preds$ai_bin),
                    predictor = test.df.preds$mle_pred,
                    levels = c("0", "1"))

lasso_rocCurve <- roc(response = as.factor(test.df.preds$ai_bin),
                      predictor = test.df.preds$lasso_pred,
                      levels = c("0", "1"))

ridge_rocCurve <- roc(response = as.factor(test.df.preds$ai_bin),
                      predictor = test.df.preds$ridge_pred,
                      levels = c("0", "1"))


#make data frame of MLE ROC info
mle_data <- data.frame(
  Model = "MLE",
  Specificity = mle_rocCurve$specificities,
  Sensitivity = mle_rocCurve$sensitivities,
  AUC = as.numeric(mle_rocCurve$auc)
)
#make data frame of lasso ROC info
lasso_data <- data.frame(
  Model = "Lasso",
  Specificity = lasso_rocCurve$specificities,
  Sensitivity = lasso_rocCurve$sensitivities,
  AUC = as.numeric(lasso_rocCurve$auc)
)
#make data frame of ridge ROC info
ridge_data <- data.frame(
  Model = "Ridge",
  Specificity = ridge_rocCurve$specificities,
  Sensitivity = ridge_rocCurve$sensitivities,
  AUC = as.numeric(ridge_rocCurve$auc)
)

plot(lasso_rocCurve, print.thres=TRUE, print.auc=TRUE,
     main = "ROC Curve of Lasso Penalized Regression Model")
# Looking at the Lasso ROC Curve, we achieved a sensitivity of 
# 0.682 and a specificity of 0.834. This means that we would predict

plot(ridge_rocCurve, print.thres=TRUE, print.auc=TRUE,
     main = "ROC Curve of Ridge Penalized Regression Model")
