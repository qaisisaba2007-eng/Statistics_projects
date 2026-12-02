# Statistics_projects

# Statistical Modeling & Monte Carlo Simulations

## 1. Monte Carlo Simulation: Law of Large Numbers (LLN)

### Overview
This project demonstrates the **Law of Large Numbers (LLN)** using a Monte Carlo simulation of rolling a fair six-sided die in Python. As the number of trials increases, the sample mean converges to the theoretical expected value.

### Mathematical Formulation
Let $X_1, X_2, \dots, X_n$ be independent and identically distributed (i.i.d.) discrete uniform random variables taking values in $\{1, 2, 3, 4, 5, 6\}$.

The theoretical expected value is:
$$\mathbb{E}[X] = \sum_{i=1}^{6} i \cdot P(X=i) = \frac{1 + 2 + 3 + 4 + 5 + 6}{6} = 3.5$$

According to the Strong Law of Large Numbers, the sample average converges almost surely to $\mathbb{E}[X]$:
$$\bar{X}_n = \frac{1}{n} \sum_{i=1}^{n} X_i \xrightarrow{\text{a.s.}} 3.5 \quad \text{as } n \to \infty$$

### Tools & Libraries Used
* **Python 3**, **NumPy**, **Matplotlib**

---

## 2. Statistical Modeling: Simple Linear Regression

### Overview
This project implements an **Ordinary Least Squares (OLS) Linear Regression** model to predict student exam scores based on study hours, bridging theoretical statistical estimation with practical machine learning.

### Mathematical Formulation
We model the relationship between study hours ($X$) and exam score ($Y$) as:
$$Y = \beta_0 + \beta_1 X + \epsilon$$

Parameters are estimated by minimizing the Residual Sum of Squares (RSS):
$$\min_{\beta_0, \beta_1} \sum_{i=1}^{n} (y_i - \hat{\beta}_0 - \hat{\beta}_1 x_i)^2$$

### Tools & Libraries Used
* **Python 3**, **NumPy**, **Scikit-learn**, **Matplotlib**

---

## 3. Principal Component Analysis (PCA) for Dimensionality Reduction

## Overview
This project demonstrates the mathematical foundation and computational implementation of **Principal Component Analysis (PCA)** in **R**. By bridging linear algebra concepts (covariance matrices and eigen-decomposition) with statistical programming, this project reduces a 4-dimensional dataset (`iris`) into a 2-dimensional subspace while preserving **95.81%** of the total variance.

## Mathematical Methodology
1. **Data Standardization:** Each feature $X_j$ is centered and scaled to have zero mean and unit variance:
   $$Z_j = \frac{X_j - \mu_j}{\sigma_j}$$
2. **Covariance Matrix & Eigen-Decomposition:** Computed the $4 \times 4$ sample covariance matrix $\Sigma$ and extracted its eigenvalues ($\lambda_1, \dots, \lambda_4$) and eigenvectors to determine the directions of maximum variance.
3. **Dimensionality Reduction:** Projected the standardized data onto the first two principal components ($\text{PC}_1$ and $\text{PC}_2$), which capture **72.96%** and **22.85%** of the variance respectively.

## Tools & Packages Used
* **Language:** R
* **Packages:** `stats` (for `prcomp` and `eigen`), `dplyr`, and `ggplot2` (for visualization)

## Results & Visualization
The 2D projection clearly separates the clusters in the reduced feature space, demonstrating how high-dimensional data can be simplified without significant information loss.


