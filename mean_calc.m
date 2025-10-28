function result = mean_calc(data)
% MEAN_CALC calculates the mean of the input data
% Input: data - array of numbers
% Output: result - mean value

if isempty(data)
    error('Input data cannot be empty');
end

result = sum(data(:)) / numel(data);

% Display the result
fprintf('Mean value: %f\n', result);
end