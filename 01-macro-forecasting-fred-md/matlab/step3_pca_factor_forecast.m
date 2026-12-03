% Goal: Forecast "Industrial Production Index" (IPI) (Macro data)
% Course: Machine Learning for Economists
% The methodology is from (Stock & Watson, 2002, JASA)
% Run after third_party/fredfactors.m (uses x2 and series)

addpath('third_party');

% replicability
rng(4000, 'twister');

% (1) STANDARDISE THE DATA
x = x2;
% obtain dimensions of data
[T, N] = size(x);
% standardisation
y = (x - mean(x, 1)) ./ std(x, 0, 1);

% INDPRO column (in FRED-MD column 5 is retail sales)
target = find(strcmp(series, 'INDPRO'));

% (2) PERFORM PCA USING SINGULAR VALUE DECOMPOSITION
% svd of data
[~, sv, v] = svd(y / sqrt(T - 1));
% calculate the variances
evals = diag(sv).^2;
% obtain the principal components
evecs = v;

% (3) NUMBER OF FACTORS
% scree plot
figure; plot(evals(1:20) / N, '.'); title('Scree Plot');
[(1:10)' cumsum(evals(1:10) / N)]

% use function ABC_crit
kmax = 20;
nbck = floor(N / 10);
cmax = 3;
graph = 1;
[rhat1, rhat2] = ABC_crit(y, kmax, nbck, cmax, graph);

fprintf(' Estimated number of factors with large window %d\n', rhat1);
fprintf(' Estimated number of factors with small window %d\n', rhat2);
fprintf(' Estimated number of factors average %f\n', (rhat1 + rhat2) / 2);

% set rhat
rhat = rhat2;

% (4) OBTAIN h-STEP-AHEAD PREDICTION FOR IPI (DIRECT FORECAST)
% define h
h = 1;

% estimate full time series for each of the rhat factors
fachat = y * evecs(:, 1:rhat) / sqrt(N);

% drop the last h observations
fachat = fachat(1:end-h, :);

% extract IPI growth rate series and drop first h observations
ipi = y(h+1:end, target);

% regress IPI growth rate on fachat
beta = (fachat' * fachat) \ (fachat' * ipi);

% predict
ipi_pred = [NaN(h, 1); fachat * beta];

% plot
figure;
plot([y(:, target) ipi_pred]); axis tight;
title(strcat(num2str(h), '-step-ahead prediction of IPI'));

% RMSE
rmse_dir = sqrt(mean((y(h+1:end, target) - ipi_pred(h+1:end)).^2))
