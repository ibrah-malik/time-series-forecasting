# ============================================================
# MS 323 Time Series & Forecasting — University of Khartoum
# Part 2: Seasonal — Sudan Electricity Consumption (2007–2016)
# Model: SARIMA(2,1,1)(1,1,0)[12]
# Authors: Adam A. Yagoub & Ibrahim O. Bashir
# ============================================================

library(forecast)

# ------ 1. Load Data ------
electricity <- read.csv("data/electricity_sudan_2007_2016.csv", header = TRUE)

# Define monthly time series starting Jan 2007
Electricity <- ts(electricity, start = 2007, end = 2016, frequency = 12)

# ------ 2. Descriptive Statistics ------
summary(Electricity)
sd(Electricity)

# ------ 3. Plot Original Series ------
plot(Electricity, main = "time series plot of observations",
     col = "blue", ylab = "Electricity", xlab = "Time")

# ------ 4. Remove General Trend (First Difference) ------
difference1 <- diff(Electricity)
plot(difference1, main = "Time Series Plot of Differences",
     ylab = "difference1", xlab = "Time")

# ------ 5. Remove Seasonal Trend (Seasonal Difference, lag=12) ------
difference1s <- diff(difference1, lag = 12)
plot(difference1s, main = "Time Series Plot of Seasonal Differences",
     ylab = "difference1s", xlab = "Time")

# ------ 6. ACF and PACF After Stationarity ------
acf(difference1s,  main = "Autocorrelation Function After Removing Seasonal effect")
pacf(difference1s, main = "Partial Autocorrelation Function After Removing Seasonal effect")

# Print values
ACF  <- acf(difference1s)
PACF <- pacf(difference1s)
print(ACF$acf)
print(PACF$acf)

# ------ 7. Fit and Compare Models ------

# Best model (lowest AIC)
fited1 <- arima(Electricity, order = c(2,1,1), seasonal = c(1,1,0))
# AIC = 2349.63 ✅ BEST

fited2 <- arima(Electricity, order = c(1,1,1), seasonal = c(1,1,1))
# AIC = 2357.40

fited3 <- arima(Electricity, order = c(2,1,0), seasonal = c(1,1,1))
# AIC = 2357.40

fited4 <- arima(Electricity, order = c(1,1,2), seasonal = c(1,1,0))
# AIC = 2358.73

# Print summaries
print(fited1)
cat("\nAIC Comparison:\n")
cat("SARIMA(2,1,1)(1,1,0)[12]:", AIC(fited1), "\n")
cat("SARIMA(1,1,1)(1,1,1)[12]:", AIC(fited2), "\n")
cat("SARIMA(2,1,0)(1,1,1)[12]:", AIC(fited3), "\n")
cat("SARIMA(1,1,2)(1,1,0)[12]:", AIC(fited4), "\n")

# ------ 8. Diagnostic Checking ------
tsdiag(fited1)

acf(residuals(fited1),  main = "Autocorrelation Function Of The Residuals")

# Ljung-Box Test
Box.test(residuals(fited1), fitdf = 4, lag = 20, type = "Ljung")
# p-value = 0.06845 > 0.05 → Do NOT reject H0 → Model is adequate ✅

# ------ 9. Forecasting (2017–2026, 120 months) ------
forecasts <- forecast(fited1, h = 120)
print(forecasts)
plot(forecasts, main = "Forecasts from ARIMA(2,1,1)(1,1,0)[12]",
     ylab = "Electric consumption", xlab = "Time")
