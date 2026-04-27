# ============================================================
# MS 323 Time Series & Forecasting — University of Khartoum
# Part 1: Non-Seasonal — US Coffee Consumption (1910–1970)
# Model: ARIMA(1,1,1)
# Authors: Adam A. Yagoub & Ibrahim O. Bashir
# ============================================================

library(forecast)

# ------ 1. Load Data ------
coffee <- read.csv("data/coffee_consumption_1910_1970.csv", header = TRUE)
coffee_ts <- ts(coffee$coffee_consumption, start = 1910)

# ------ 2. Descriptive Statistics ------
summary(coffee_ts)
sd(coffee_ts)

# ------ 3. Plot Original Series ------
plot(coffee_ts, col = "blue", main = "US Coffee Consumption 1910–1970",
     ylab = "Coffee Consumption", xlab = "Time")

# ------ 4. Test Stationarity (ACF of original) ------
acf(coffee_ts, main = "ACF of Original Series")

# ------ 5. First Difference to Achieve Stationarity ------
first_difference <- diff(coffee_ts)

plot(first_difference, col = "blue",
     main = "Time Series After First Difference",
     ylab = "coffee_consumption", xlab = "Time")

acf(first_difference, main = "ACF After First Difference")
pacf(first_difference, main = "PACF After First Difference")

# Values
acf(first_difference)$acf
pacf(first_difference)$acf

# ------ 6. Model Identification ------
# From ACF: cuts off after lag 1  → MA(1)
# From PACF: cuts off after lag 1 → AR(1)
# Combined with d=1: ARIMA(1,1,1)

# ------ 7. Parameter Estimation ------
fit <- arima(coffee_ts, order = c(1, 1, 1))
summary(fit)
# ar1 = -0.3176, ma1 = -0.9779, AIC = 192.25

# ------ 8. Diagnostic Checking ------
acf(residuals(fit), main = "ACF of Residuals")
pacf(residuals(fit), main = "PACF of Residuals")

# Ljung-Box Test (H0: residuals are white noise)
Box.test(residuals(fit), fitdf = 2, lag = 10, type = "Ljung")
# p-value = 0.6773 > 0.05 → Do NOT reject H0 → Model is adequate ✅

# ------ 9. Forecasting (1971–1980) ------
forecasts <- forecast(fit, h = 10)
print(forecasts)
plot(forecasts, main = "Forecasts from ARIMA(1,1,1)",
     ylab = "Coffee Consumption", xlab = "Time")
