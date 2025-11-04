% MATLAB script to plot multiple lines and save to a file with random name
% Generate random filename
random_name = strcat('plot_', num2str(randi(999999)), '.png');

% Create x values
x = linspace(0, 10, 100);

% Create multiple y values for different lines
y1 = sin(x);
y2 = cos(x);
y3 = sin(x) .* cos(x);
y4 = exp(-x/5);

% Create the plot with multiple lines
figure;
plot(x, y1, 'r-', 'LineWidth', 2); hold on;
plot(x, y2, 'b--', 'LineWidth', 2);
plot(x, y3, 'g:', 'LineWidth', 2);
plot(x, y4, 'm-.', 'LineWidth', 2);

% Add labels and title
xlabel('X-axis');
ylabel('Y-axis');
title('Multiple Lines Plot');
legend('sin(x)', 'cos(x)', 'sin(x)cos(x)', 'exp(-x/5)', 'Location', 'best');
grid on;

% Save the plot to a file with random name
saveas(gcf, random_name);

fprintf('Plot saved as %s\n', random_name);