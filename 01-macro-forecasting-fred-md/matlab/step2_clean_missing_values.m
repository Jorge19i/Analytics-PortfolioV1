% Clean missing values in the transformed FRED-MD data
% Run after third_party/fredfactors.m (uses yt from the workspace)

% NaNs per column before cleaning
disp(nan_report(yt));

% Remove the series with too many missing values
columnsToRemove = [58, 60, 94, 122, 126];
yyCols = yt;
yyCols(:, columnsToRemove) = [];

% Remove the first 10 rows and the last 2
yyCols(1:10, :) = [];
yyCols(end-1:end, :) = [];

disp(nan_report(yyCols));

% Where are the NaNs left
[nanRow, nanCol] = find(isnan(yyCols));
for i = 1:length(nanRow)
    fprintf('NaN found at row %d, column %d\n', nanRow(i), nanCol(i));
end
totalNaNs = sum(isnan(yyCols), 'all')

writematrix(yyCols, fullfile('..', 'data', 'fredmd_panel_clean_matlab.csv'));


function resultTable = nan_report(X)
    % count NaNs in each column
    if istable(X)
        columnNames = X.Properties.VariableNames;
        nanCounts = sum(isnan(X{:, :}), 1)';
    else
        columnNames = arrayfun(@(k) sprintf('Column%d', k), 1:size(X, 2), ...
                               'UniformOutput', false);
        nanCounts = sum(isnan(X), 1)';
    end
    resultTable = table(columnNames', nanCounts, ...
                        'VariableNames', {'Column', 'NaN_Count'});
end
