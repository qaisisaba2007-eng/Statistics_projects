# Statistics_projects

# Statistical Modeling & Monte Carlo Simulations

## 1. Monte Carlo Simulation: Law of Large Numbers (LLN)

## Overview
This project demonstrates the **Law of Large Numbers (LLN)** using a Monte Carlo simulation of rolling a fair six-sided die in Python. As the number of trials increases, the sample mean converges to the theoretical expected value.

## Mathematical Formulation
Let $X_1, X_2, \dots, X_n$ be independent and identically distributed (i.i.d.) discrete uniform random variables taking values in $\{1, 2, 3, 4, 5, 6\}$.

The theoretical expected value is:
$$\mathbb{E}[X] = \sum_{i=1}^{6} i \cdot P(X=i) = \frac{1 + 2 + 3 + 4 + 5 + 6}{6} = 3.5$$

According to the Strong Law of Large Numbers, the sample average $\bar{X}_n$ converges almost surely to $\mathbb{E}[X]$:
$$\bar{X}_n = \frac{1}{n} \sum_{i=1}^{n} X_i \xrightarrow{\text{a.s.}} 3.5 \quad \text{as } n \to \infty$$

## Tools & Libraries Used
* **Python 3**
* **NumPy:** For random number generation and cumulative mean computation.
* **Matplotlib:** For visualizing convergence.

## Key Takeaway
The generated plot illustrates how initial fluctuations diminish as $n \to 5000$, empirically validating asymptotic probability. 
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
