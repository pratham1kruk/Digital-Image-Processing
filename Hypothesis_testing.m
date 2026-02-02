% Given data
mu0 = 500;        % Claimed mean lifetime
xbar = 485;       % Sample mean
sigma = 60;       % Population standard deviation
n = 36;           % Sample size
alpha = 0.05;     % Significance level

% Standard error
SE = sigma / sqrt(n);

% Z-test statistic
Z = (xbar - mu0) / SE;

% Critical value for left-tailed test
Z_critical = norminv(alpha);

% Display results
fprintf('Z statistic = %.4f\n', Z);
fprintf('Critical Z value = %.4f\n', Z_critical);

% Decision
if Z < Z_critical
    disp('Reject H0: The manufacturer’s claim is not supported.');
else
    disp('Fail to reject H0: The manufacturer’s claim is supported.');
end
