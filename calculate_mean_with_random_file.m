function calculate_mean_with_random_file(data)
% CALCULATE_MEAN_WITH_RANDOM_FILE calculates the mean of input data and saves it to a file with random name
% Input: data - array of numbers

if isempty(data)
    error('Input data cannot be empty');
end

% Calculate mean
mean_value = sum(data(:)) / numel(data);

% Generate random filename
random_name = ['result_' num2str(randi(9999)) '.txt'];

% Save mean value to file with random name
fid = fopen(random_name, 'w');
fprintf(fid, 'Mean value: %f\n', mean_value);
fclose(fid);

fprintf('Mean value (%f) saved to file: %s\n', mean_value, random_name);
end