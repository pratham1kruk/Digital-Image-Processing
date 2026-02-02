from scipy.stats import norm

# Given data
mu0 = 500         # Claimed mean lifetime
xbar = 485        # Sample mean
sigma = 60        # Population standard deviation
n = 36            # Sample size
alpha = 0.05      # Significance level

# Standard error
SE = sigma / (n ** 0.5)

# Z-test statistic
Z = (xbar - mu0) / SE

# Critical value for left-tailed test
Z_critical = norm.ppf(alpha)

print(f"Z statistic = {Z:.4f}")
print(f"Critical Z value = {Z_critical:.4f}")

# Decision
if Z < Z_critical:
    print("Reject H0: The manufacturer’s claim is not supported.")
else:
    print("Fail to reject H0: The manufacturer’s claim is supported.")
