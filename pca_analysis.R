# ==============================================================================
# Project: Principal Component Analysis (PCA) for Dimensionality Reduction
# Author: Saba Ammar Mohammed Alqaisi
# Description: Applying linear algebra (eigen-decomposition) and R's stats/ggplot2
#              packages to reduce a 4-dimensional dataset into 2 principal components.
# ==============================================================================

# 1. Load required libraries (تأكدي من تثبيت tidyverse أو ggplot2 مسبقاً)
library(ggplot2)
library(dplyr)

# 2. Load and inspect the built-in 'iris' dataset (4 numerical features + 1 label)
data("iris")
X <- iris[, 1:4]          # Extract the 4 numerical columns (4D feature matrix)
species <- iris$Species   # Extract the target labels

# 3. Standardize the data (Mean = 0, Variance = 1)
# Essential step in PCA so variables with larger scales do not dominate
X_scaled <- scale(X)

# 4. Mathematical Verification using Linear Algebra (Covariance & Eigenvalues)
cov_matrix <- cov(X_scaled)                # Compute the 4x4 covariance matrix
eigen_decomp <- eigen(cov_matrix)          # Eigen-decomposition
eigenvalues <- eigen_decomp$values         # Variance explained by each component
prop_variance <- eigenvalues / sum(eigenvalues)

cat("Proportion of Variance Explained by each PC:\n")
print(round(prop_variance * 100, 2))       # PC1 + PC2 explain ~95.8% of total variance!

# 5. Perform PCA using R's built-in 'prcomp' function
pca_model <- prcomp(X_scaled, center = TRUE, scale. = TRUE)
summary(pca_model)

# 6. Prepare data for visualization (Projecting 4D data onto 2D space: PC1 & PC2)
pca_data <- as.data.frame(pca_model$x)
pca_data$Species <- species

# 7. Visualize the 2D projection using ggplot2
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

# Display and save the plot
print(pca_plot)
ggsave("pca_projection.png", plot = pca_plot, width = 8, height = 6, dpi = 300)
