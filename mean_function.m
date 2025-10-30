function result = calculateMean(data)
% This function calculates the mean value of the input data
% Input: data - array or matrix of numeric values
% Output: result - the mean value

    if isempty(data)
        result = NaN; % Return NaN for empty input
    else
        result = sum(data(:)) / numel(data); % Calculate mean
    end
end