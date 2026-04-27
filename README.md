# 📈 Time Series Analysis & Forecasting
### MS 323 — University of Khartoum, Department of Statistics | Fall 2021

> **Forecasting coffee consumption (USA) and electricity demand (Sudan)** using Box-Jenkins methodology — ARIMA and SARIMA models implemented in R.

---

## 👥 Authors
| Name | Role |
|------|------|
| Adam A. Yagoub | Researcher |
| Ibrahim O. Bashir | Researcher |

**Supervisor:** Dr. Adil E. Yousif

---

## 📋 Project Overview

This project applies the **Box-Jenkins methodology** to two real-world time series datasets:

| | Part 1 | Part 2 |
|---|---|---|
| **Topic** | US Coffee Consumption | Sudan Electricity Demand |
| **Period** | 1910 – 1970 (annual) | 2007 – 2016 (monthly) |
| **Type** | Non-Seasonal | Seasonal |
| **Model** | ARIMA(1,1,1) | SARIMA(2,1,1)(1,1,0)[12] |
| **Forecast Horizon** | 1971 – 1980 | 2017 – 2026 |

---

## 🔬 Methodology

The Box-Jenkins method follows four key steps:

```
1. Testing Stationarity  →  ACF / PACF plots + differencing
2. Model Identification  →  Matching ACF/PACF patterns to model types
3. Parameter Estimation  →  arima() function in R
4. Diagnostic Checking   →  Ljung-Box test + residual ACF
```

---

## 📊 Part 1 — Non-Seasonal: US Coffee Consumption

### Data Summary
| Min | 1st Qu | Median | Mean | 3rd Qu | Max | Std Dev |
|-----|--------|--------|------|--------|-----|---------|
| 8.30 | 12.20 | 13.80 | 13.85 | 15.80 | 20.10 | 2.508 |

### Model: ARIMA(1,1,1)

**Equation:**
```
(1 + 0.3176 B)(1 − B) z̃ₜ = (1 + 0.9779 B) aₜ
```

**Estimated Parameters:**
| Parameter | Estimate | Std. Error |
|-----------|----------|------------|
| ar1 | -0.3176 | 0.1253 |
| ma1 | -0.9779 | 0.0808 |

- **AIC:** 192.25  
- **Ljung-Box p-value:** 0.6773 ✅ (residuals are white noise — model is adequate)

### Forecast Results (1971–1980)
| Year | Point Forecast | Lower 95% | Upper 95% |
|------|---------------|-----------|-----------|
| 1971 | 14.064 | 11.854 | 16.274 |
| 1972 | 14.091 | 11.481 | 16.700 |
| 1973 | 14.093 | 11.176 | 17.011 |
| 1974 | 14.094 | 10.901 | 17.286 |
| 1975 | 14.094 | 10.648 | 17.539 |
| 1976 | 14.094 | 10.413 | 17.774 |
| 1977 | 14.094 | 10.192 | 17.996 |
| 1978 | 14.094 | 9.982 | 18.205 |
| 1979 | 14.094 | 9.783 | 18.404 |
| 1980 | 14.094 | 9.593 | 18.595 |

---

## ⚡ Part 2 — Seasonal: Sudan Electricity Consumption

### Data Summary
| Min | 1st Qu | Median | Mean | 3rd Qu | Max | Std Dev |
|-----|--------|--------|------|--------|-----|---------|
| 268,497 | 483,756 | 688,252 | 714,563 | 877,253 | 1,508,948 | 303,923 |

### Stationarity — Two-Step Differencing
The series required **two rounds** of differencing to achieve stationarity:
1. **First difference** `∇Zₜ = Zₜ − Zₜ₋₁` → removed general trend
2. **Seasonal difference** `∇∇₁₂Zₜ = Zₜ₋₁ − Zₜ₋₁₂` → removed seasonal pattern (period = 12 months)

### Model: SARIMA(2,1,1)(1,1,0)[12]

**Equation:**
```
(1 − 0.3054B − 0.2376B²)(1 − B)(1 − B¹²) Ẑₜ = (1 + 0.9617B) âₜ
```

**Estimated Parameters:**
| Parameter | Estimate | Std. Error |
|-----------|----------|------------|
| ar1 | 0.3054 | 0.1091 |
| ar2 | 0.2376 | 0.1188 |
| ma1 | -0.9617 | 0.0421 |
| sar1 | -0.3965 | 0.1220 |

### Model Comparison (AIC — lower is better)
| Model | AIC |
|-------|-----|
| **SARIMA(2,1,1)(1,1,0)[12]** ✅ | **2349.63** |
| SARIMA(2,1,0)(1,1,1)[12] | 2357.40 |
| SARIMA(1,1,1)(1,1,1)[12] | 2357.40 |
| SARIMA(1,1,2)(1,1,0)[12] | 2358.73 |

- **Ljung-Box p-value:** 0.06845 ✅ (model is adequate)

### Forecast Results (2017–2025, annual average MWh)
| Year | Forecast | Lower 95% | Upper 95% |
|------|----------|-----------|-----------|
| 2017 | 15,934,992 | 13,296,378 | 18,573,605 |
| 2018 | 17,304,589 | 14,524,404 | 20,084,775 |
| 2019 | 18,856,775 | 15,882,355 | 21,831,196 |
| 2020 | 19,866,898 | 16,590,230 | 23,143,567 |
| 2021 | 21,041,685 | 17,494,417 | 24,588,953 |
| 2022 | 22,421,784 | 18,575,791 | 26,267,777 |
| 2023 | 23,788,588 | 19,617,471 | 27,959,705 |
| 2024 | 24,934,924 | 20,430,433 | 29,439,416 |
| 2025 | 26,094,149 | 21,187,615 | 31,000,682 |

---

## 💻 R Code — How to Run

### Requirements
```r
install.packages("forecast")
install.packages("tseries")
```

### Part 1 — Coffee (ARIMA)
```r
# Load data
coffee <- read.csv("data/coffee_consumption_1910_1970.csv", header = TRUE)

# Plot original series
plot(coffee, col = "blue", main = "US Coffee Consumption 1910-1970")

# Check stationarity
acf(coffee)

# First difference to achieve stationarity
first_difference <- diff(coffee)
plot(first_difference)
acf(first_difference)
pacf(first_difference)

# Fit ARIMA(1,1,1)
fit <- arima(coffee, order = c(1, 1, 1))
summary(fit)

# Diagnostic check
acf(residuals(fit))
Box.test(residuals(fit), fitdf = 2, lag = 10, type = "Ljung")

# Forecast 10 years ahead
library(forecast)
forecast(fit, h = 10)
```

### Part 2 — Electricity (SARIMA)
```r
# Load data
electricity <- read.csv("data/electricity_sudan_2007_2016.csv", header = TRUE)

# Define time series structure (monthly, starts 2007)
Electricity <- ts(electricity, start = 2007, end = 2016, frequency = 12)
plot(Electricity, main = "Sudan Electricity Consumption", col = "blue")

# Step 1: First difference (remove trend)
difference1 <- diff(Electricity)

# Step 2: Seasonal difference (remove seasonality)
difference1s <- diff(difference1, lag = 12)
plot(difference1s)

# ACF and PACF after differencing
acf(difference1s)
pacf(difference1s)

# Fit SARIMA(2,1,1)(1,1,0)[12]
fited1 <- arima(Electricity, order = c(2,1,1), seasonal = c(1,1,0))
summary(fited1)

# Diagnostic check
tsdiag(fited1)
Box.test(residuals(fited1), fitdf = 4, lag = 20, type = "Ljung")

# Forecast 10 years (120 months) ahead
library(forecast)
forecast(fited1, h = 120)
```

---

## 📁 Repository Structure

```
📦 time-series-forecasting/
 ┣ 📂 data/
 ┃ ┣ 📄 coffee_consumption_1910_1970.csv
 ┃ ┗ 📄 electricity_sudan_2007_2016.csv
 ┣ 📂 R/
 ┃ ┣ 📄 part1_coffee_arima.R
 ┃ ┗ 📄 part2_electricity_sarima.R
 ┣ 📂 plots/
 ┃ ┣ 🖼️ (ACF, PACF, forecast plots)
 ┣ 📂 report/
 ┃ ┗ 📄 Timeseries_project.pdf
 ┗ 📄 README.md
```

---

## 🔑 Key Concepts

| Term | Definition |
|------|-----------|
| **ARIMA(p,d,q)** | AutoRegressive Integrated Moving Average — p=AR order, d=differencing, q=MA order |
| **SARIMA(p,d,q)(P,D,Q)[s]** | Seasonal ARIMA — adds seasonal components P, D, Q with period s |
| **ACF** | Auto-Correlation Function — measures correlation between observations at different lags |
| **PACF** | Partial ACF — correlation after removing effects of shorter lags |
| **Stationarity** | A series with constant mean and variance over time |
| **Ljung-Box Test** | Tests whether residuals are white noise (p > 0.05 = model is adequate) |
| **AIC** | Akaike Information Criterion — lower = better model fit |

---

## 📚 References

- Box, G. E. P., & Jenkins, G. M. (1976). *Time Series Analysis: Forecasting and Control*
- Data source (coffee): [Kaggle Open Time Series Data](https://www.kaggle.com/krish525/open-time-series-data)
- Data source (electricity): Sudan National Electric Grid (2007–2016)

---

## 🛠️ Tools Used

![R](https://img.shields.io/badge/R-276DC3?style=for-the-badge&logo=r&logoColor=white)
![Statistics](https://img.shields.io/badge/Statistics-Time%20Series-orange?style=for-the-badge)
![University](https://img.shields.io/badge/University%20of%20Khartoum-Statistics-green?style=for-the-badge)
