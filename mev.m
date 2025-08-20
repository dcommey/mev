%% MATLAB Simulation for Game-Theoretic Analysis of MEV

clear; clc; close all;

set(groot, 'defaultAxesTickLabelInterpreter','latex');
set(groot, 'defaultLegendInterpreter','latex');
set(groot, 'defaultTextInterpreter','latex');
set(groot, 'defaultLineLineWidth', 2);
set(groot, 'defaultAxesFontSize', 14);
set(groot, 'defaultAxesLineWidth', 1);
set(groot, 'defaultAxesBox', 'on');
set(groot, 'defaultAxesGridLineStyle', ':');
set(groot, 'defaultAxesGridAlpha', 0.3);

blue_color = [0, 0.4470, 0.7410];
red_color = [0.8500, 0.3250, 0.0980];
green_color = [0.4660, 0.6740, 0.1880];
black_color = [0, 0, 0];

%% Simulation 1: Multi-Searcher Competition (with Empirical Data)
fprintf('Running Simulation 1: Multi-Searcher Competition...\n');

% --- Parameters ---
% EMPIRICAL VALUE: Average MEV opportunity value in ETH, informed by on-chain analysis.
v = 0.15; 
% Maximum number of competing searchers to simulate
n_max = 20; 
% Range of searchers
n_searchers = 2:n_max; 
empirical_n = 9; 

% --- Calculations ---
equilibrium_bids = v .* (n_searchers - 1) ./ n_searchers; % Equilibrium bids
winner_profit = v - equilibrium_bids; % Winner's profit

% --- Create Figure 1 ---
fig1 = figure('Name', 'Multi-Searcher Competition Effects', ...
              'Position', [100, 100, 800, 600], ...
              'Color', 'white', ...
              'PaperPositionMode', 'auto');
% Create axes with specific properties
ax1 = axes('Parent', fig1);
hold(ax1, 'on');
grid(ax1, 'on');
box(ax1, 'on');

% Plot Winning Bid (left y-axis)
yyaxis(ax1, 'left');
p1 = plot(ax1, n_searchers, equilibrium_bids, '-o', ...
          'Color', blue_color, ...
          'MarkerFaceColor', blue_color, ...
          'MarkerSize', 6, ...
          'LineWidth', 2, ...
          'DisplayName', 'Winning Bid ($p^*$)');
ylabel(ax1, 'Winning Bid (ETH)', 'FontSize', 14, 'FontWeight', 'bold');
ylim(ax1, [0, v * 1.05]);
ax1.YColor = blue_color;

% Plot Winner's Profit (right y-axis)
yyaxis(ax1, 'right');
p2 = plot(ax1, n_searchers, winner_profit, '-s', ...
          'Color', red_color, ...
          'MarkerFaceColor', red_color, ...
          'MarkerSize', 6, ...
          'LineWidth', 2, ...
          'DisplayName', 'Winner''s Profit');
ylabel(ax1, 'Winner Profit (ETH)', 'FontSize', 14, 'FontWeight', 'bold');
ylim(ax1, [0, v]);
ax1.YColor = red_color;

% Add empirical observation
empirical_bid_val = v * (empirical_n - 1) / empirical_n;
xline(ax1, empirical_n, '--', 'Color', black_color, 'LineWidth', 1.5, 'Alpha', 0.7);

% Switch back to left y-axis for the empirical point
yyaxis(ax1, 'left');
p3 = plot(ax1, empirical_n, empirical_bid_val, 'd', ...
          'Color', black_color, ...
          'MarkerFaceColor', black_color, ...
          'MarkerSize', 10, ...
          'LineWidth', 2, ...
          'DisplayName', sprintf('Empirical Point ($n=%d$)', empirical_n));

% Labels and title
title(ax1, sprintf('MEV Competition Dynamics (Value = %.3f ETH)', v), ...
      'FontSize', 16, 'FontWeight', 'bold');
xlabel(ax1, 'Number of Competing Searchers ($n$)', 'FontSize', 14, 'FontWeight', 'bold');

% Legend
legend(ax1, [p1, p2, p3], 'Location', 'east', 'FontSize', 12);

% Grid properties
ax1.GridLineStyle = ':';
ax1.GridAlpha = 0.3;
ax1.XMinorGrid = 'off';
ax1.YMinorGrid = 'off';
hold(ax1, 'off');

% Save Figure 1 as PDF
print(fig1, 'MEV_Competition_Dynamics', '-dpdf', '-r300', '-bestfit');
fprintf('Figure 1 saved as: MEV_Competition_Dynamics.pdf\n');

%% Simulation 2: Commit-Reveal Mechanism Effectiveness
fprintf('\nRunning Simulation 2: Commit-Reveal Mechanism...\n');

% --- Parameters ---
% Initial MEV value (normalized)
mev_initial = 1.0; 
% HYPOTHETICAL PARAMETER: A realistic arrival rate of new, invalidating opportunities for simulation purposes.
lambda = 0.4; 
% Maximum reveal delay in blocks
k_max = 10; 
% Range of reveal delays to simulate
k_delay = 0:k_max; 

% --- Calculation ---
mev_remaining = mev_initial .* exp(-lambda .* k_delay); % Remaining MEV

% --- Create Figure 2 ---
fig2 = figure('Name', 'Commit-Reveal Mechanism Effectiveness', ...
              'Position', [200, 200, 800, 600], ...
              'Color', 'white', ...
              'PaperPositionMode', 'auto');
% Create axes
ax2 = axes('Parent', fig2);
hold(ax2, 'on');

% Plot with filled area
area(ax2, k_delay, mev_remaining * 100, ...
                 'FaceColor', green_color, ...
                 'FaceAlpha', 0.3, ...
                 'EdgeColor', 'none');
                 
% Main line plot
plot(ax2, k_delay, mev_remaining * 100, '-o', ...
                 'Color', green_color, ...
                 'MarkerFaceColor', green_color, ...
                 'MarkerSize', 8, ...
                 'LineWidth', 2.5);

% Add horizontal reference lines
yline(ax2, 50, '--', 'Color', [0.5, 0.5, 0.5], 'LineWidth', 1.5, 'Alpha', 0.7);
yline(ax2, 25, '--', 'Color', [0.5, 0.5, 0.5], 'LineWidth', 1.5, 'Alpha', 0.7);

% Text annotations for reference lines
text(ax2, k_max-0.5, 52, '50\% MEV', 'FontSize', 11, 'Color', [0.5, 0.5, 0.5]);
text(ax2, k_max-0.5, 27, '25\% MEV', 'FontSize', 11, 'Color', [0.5, 0.5, 0.5]);

% Grid and box
grid(ax2, 'on');
box(ax2, 'on');

% Labels and title
title(ax2, sprintf('Effectiveness of Commit-Reveal Scheme ($\\lambda = %.1f$)', lambda), ...
      'FontSize', 16, 'FontWeight', 'bold');
xlabel(ax2, 'Reveal Delay in Blocks ($k$)', 'FontSize', 14, 'FontWeight', 'bold');
ylabel(ax2, 'Percentage of Original MEV Remaining (\%)', 'FontSize', 14, 'FontWeight', 'bold');

% Axis limits and properties
ylim(ax2, [0, 105]);
xlim(ax2, [0, k_max]);
ax2.GridLineStyle = ':';
ax2.GridAlpha = 0.3;
ax2.XMinorGrid = 'off';
ax2.YMinorGrid = 'off';

% Add data labels at key points
for k = [1, 3, 5, 7, 10]
    idx = find(k_delay == k);
    if ~isempty(idx)
        value = mev_remaining(idx) * 100;
        text(ax2, k, value + 3, sprintf('%.1f\\%%', value), ...
             'HorizontalAlignment', 'center', ...
             'FontSize', 10, ...
             'FontWeight', 'bold');
    end
end
hold(ax2, 'off');

% Save Figure 2 as PDF
print(fig2, 'Commit_Reveal_Effectiveness', '-dpdf', '-r300', '-bestfit');
fprintf('Figure 2 saved as: Commit_Reveal_Effectiveness.pdf\n');

%% Create Combined Figure for Paper
fprintf('\nCreating combined figure for paper...\n');

% Create a larger figure with subplots
fig3 = figure('Name', 'MEV Game-Theoretic Analysis', ...
              'Position', [50, 50, 1200, 500], ...
              'Color', 'white', ...
              'PaperPositionMode', 'auto', ...
              'PaperSize', [12, 5]);

% --- Subplot 1: Multi-Searcher Competition ---
subplot(1, 2, 1);
ax3a = gca;
hold(ax3a, 'on');
grid(ax3a, 'on');
box(ax3a, 'on');
% Plot on left y-axis
yyaxis(ax3a, 'left');
plot(ax3a, n_searchers, equilibrium_bids, '-o', ...
     'Color', blue_color, ...
     'MarkerFaceColor', blue_color, ...
     'MarkerSize', 5, ...
     'LineWidth', 2);
ylabel(ax3a, 'Winning Bid (ETH)', 'FontSize', 12, 'FontWeight', 'bold');
ylim(ax3a, [0, v * 1.05]);
ax3a.YColor = blue_color;

% Plot on right y-axis
yyaxis(ax3a, 'right');
plot(ax3a, n_searchers, winner_profit, '-s', ...
     'Color', red_color, ...
     'MarkerFaceColor', red_color, ...
     'MarkerSize', 5, ...
     'LineWidth', 2);
ylabel(ax3a, 'Winner Profit (ETH)', 'FontSize', 12, 'FontWeight', 'bold');
ylim(ax3a, [0, v]);
ax3a.YColor = red_color;

% Add empirical observation
xline(ax3a, empirical_n, '--', 'Color', black_color, 'LineWidth', 1.5, 'Alpha', 0.7);
yyaxis(ax3a, 'left');
plot(ax3a, empirical_n, empirical_bid_val, 'd', ...
     'Color', black_color, ...
     'MarkerFaceColor', black_color, ...
     'MarkerSize', 8, ...
     'LineWidth', 2);
title(ax3a, '(a) MEV Competition Dynamics', 'FontSize', 14, 'FontWeight', 'bold');
xlabel(ax3a, 'Number of Competing Searchers ($n$)', 'FontSize', 12);
ax3a.GridLineStyle = ':';
ax3a.GridAlpha = 0.3;

% --- Subplot 2: Commit-Reveal Mechanism ---
subplot(1, 2, 2);
ax3b = gca;
hold(ax3b, 'on');
area(ax3b, k_delay, mev_remaining * 100, ...
     'FaceColor', green_color, ...
     'FaceAlpha', 0.3, ...
     'EdgeColor', 'none');
plot(ax3b, k_delay, mev_remaining * 100, '-o', ...
     'Color', green_color, ...
     'MarkerFaceColor', green_color, ...
     'MarkerSize', 6, ...
     'LineWidth', 2.5);
yline(ax3b, 50, '--', 'Color', [0.5, 0.5, 0.5], 'LineWidth', 1.5, 'Alpha', 0.7);
yline(ax3b, 25, '--', 'Color', [0.5, 0.5, 0.5], 'LineWidth', 1.5, 'Alpha', 0.7);
grid(ax3b, 'on');
box(ax3b, 'on');
title(ax3b, '(b) Commit-Reveal Effectiveness', 'FontSize', 14, 'FontWeight', 'bold');
xlabel(ax3b, 'Reveal Delay in Blocks ($k$)', 'FontSize', 12);
ylabel(ax3b, 'MEV Remaining (\%)', 'FontSize', 12, 'FontWeight', 'bold');
ylim(ax3b, [0, 105]);
xlim(ax3b, [0, k_max]);
ax3b.GridLineStyle = ':';
ax3b.GridAlpha = 0.3;
hold(ax3b, 'off');

% Adjust subplot spacing
set(fig3, 'PaperPosition', [0, 0, 12, 5]);

% Save combined figure as PDF
print(fig3, 'MEV_Analysis_Combined', '-dpdf', '-r300', '-bestfit');
fprintf('Combined figure saved as: MEV_Analysis_Combined.pdf\n');

% Save as high-resolution PNG as well (useful for presentations)
print(fig3, 'MEV_Analysis_Combined', '-dpng', '-r600');
fprintf('Combined figure also saved as: MEV_Analysis_Combined.png\n');

fprintf('\nAll figures have been saved successfully!\n');
fprintf('Files created:\n');
fprintf('  - MEV_Competition_Dynamics.pdf\n');
fprintf('  - Commit_Reveal_Effectiveness.pdf\n');
fprintf('  - MEV_Analysis_Combined.pdf\n');
fprintf('  - MEV_Analysis_Combined.png\n');
%% --- End of Script ---