% P2.8 - Monte Carlo Simulation: Area of Region S0
% EECE-3468 Analysis of Random Phenomena
%
% S  = {(x,y) | -1 <= x <= 1, -1 <= y <= 1}  (unit square, area = 4)
% S0 = points in S closer to (0.2, 0.4) than to any edge of S

clear; clc; close all;

%% Parameters
N = 1e6;          % number of random samples
px = 0.2;         % interior point x-coordinate
py = 0.4;         % interior point y-coordinate

%% Generate uniform 2D random variables over S
X = -1 + 2*rand(1, N);   % uniform over [-1, 1]
Y = -1 + 2*rand(1, N);   % uniform over [-1, 1]

%% Compute distances
% Distance from each point to the interior point (px, py)
d_point = sqrt((X - px).^2 + (Y - py).^2);

% Distance from each point to each edge of S
% Left edge:   x = -1  ->  dist = X - (-1) = X + 1
% Right edge:  x =  1  ->  dist = 1 - X
% Bottom edge: y = -1  ->  dist = Y + 1
% Top edge:    y =  1  ->  dist = 1 - Y
d_left   = X + 1;
d_right  = 1 - X;
d_bottom = Y + 1;
d_top    = 1 - Y;

% Minimum distance to any edge
d_edge = min([d_left; d_right; d_bottom; d_top]);

%% Classify points — assign to S0 if closer to point than to any edge
in_S0 = d_point < d_edge;

%% Estimate area
% Area of S = 4, so: area(S0) / area(S) = count(S0) / N
% => area(S0) = 4 * count(S0) / N
area_S0 = 4 * sum(in_S0) / N;

fprintf('Number of samples:      %d\n', N);
fprintf('Points inside S0:       %d\n', sum(in_S0));
fprintf('Estimated area of S0:   %.5f\n', area_S0);

%% Plot S0
figure('Color', 'white', 'Position', [100 100 600 600]);

% Plot points in S0 in red, subsample for rendering speed if N is large
plot_idx = find(in_S0);

if numel(plot_idx) > 50000
    plot_idx = plot_idx(randperm(numel(plot_idx), 50000));
end

plot(X(plot_idx), Y(plot_idx), '.', 'Color', [0.85 0.1 0.1], 'MarkerSize', 1);

hold on;

% Mark the interior point
plot(px, py, 'b+', 'MarkerSize', 12, 'LineWidth', 2);

% Square boundary
rectangle('Position', [-1 -1 2 2], 'EdgeColor', 'k', 'LineWidth', 1.5);

xlabel('x-axis', 'FontSize', 12);
ylabel('y-axis', 'FontSize', 12);
title('Region S_0', 'FontSize', 14);
text(px + 0.05, py + 0.05, 'S_0', 'FontSize', 13, 'FontWeight', 'bold');
text(-0.3, -0.75, sprintf('Area = %.5f', area_S0), 'FontSize', 12);
xlim([-1 1]); ylim([-1 1]);
axis square;
grid off;