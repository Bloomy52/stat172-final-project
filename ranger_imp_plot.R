# ranger_imp_plot.R
# STAT 172 Final Project
# 2026 Stack Overflow Developer Survey on AI Usage
# Copyright (c) 2026 Louie Bloomberg
# SPDX-License-Identifier: GPL-3.0-only

# This code was created to replicate the functionality of what varImpPlot
# does for a ranger object. 
# This code was created by Claude.

rangerImpPlot <- function(fit, n.var = min(12, length(fit$variable.importance)),
                          main = deparse(substitute(fit)), ...) {
  imp <- fit$variable.importance
  if (is.null(imp)) stop("Fit the model with importance = 'impurity' or 
                         'permutation'")
  ord <- rev(order(imp, decreasing = TRUE)[1:n.var])
  xmin <- if (fit$importance.mode == "impurity") 0 else min(imp[ord])
  dotchart(imp[ord], xlab = fit$importance.mode, ylab = "", main = main,
           xlim = c(xmin, max(imp)), ...)
  invisible(imp)
}