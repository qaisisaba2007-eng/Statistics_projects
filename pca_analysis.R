library(ggplot2)
library(dplyr)

data("iris")
X <- iris[, 1:4]
species <- iris$Species

X_scaled <- scale(X)

cov_matrix <- cov(X_scaled)
eigen_decomp <- eigen(cov_matrix)
eigenvalues <- eigen_decomp$values
prop_variance <- eigenvalues / sum(eigenvalues)

cat("Proportion of Variance Explained by each PC:\n")
print(round(prop_variance * 100, 2))

pca_model <- prcomp(X_scaled, center = TRUE, scale. = TRUE)
summary(pca_model)

pca_data <- as.data.frame(pca_model$x)
pca_data$Species <- species

pca_plot <- ggplot(pca_data, aes(x = PC1, y = PC2, color = Species)) +
  geom_point(size = 3, alpha = 0.8) +
  stat_ellipse(level = 0.95) +
  labs(
    title = "PCA Dimensionality Reduction (4D to 2D)",
    subtitle = "PC1 and PC2 capture 95.81% of total variance",
    x = paste0("Principal Component 1 (", round(prop_variance[1] * 100, 2), "%)"),
    y = paste0("Principal Component 2 (", round(prop_variance[2] * 100, 2), "%)")
  ) +
  theme_minimal() +
  theme(plot.title = element_text(face = "bold", size = 14))

print(pca_plot)
ggsave("pca_projection.png", plot = pca_plot, width = 8, height = 6, dpi = 300)
