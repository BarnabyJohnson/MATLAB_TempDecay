% Parameters
T0 = 100;             % initial temperature [°C]
Tamb = 10;            % ambient temperature [°C]
k = 0.005;             % cooling constant [1/s] (tune this) 
v = 1.0;               % transport speed [m/s] (so 1500 m in 1500 s)  
                      % adjust as needed
x = 0:50:1500;         % positions [m]
t = x ./ v;            % times [s] corresponding to each position

% Analytical model
T = Tamb + (T0 - Tamb) * exp(-k * t);

% Find the distance (or position) at which T is "effectively" ambient.
% Since it asymptotically approaches Tamb, you might define a threshold, e.g. within 0.1°C.
threshold = 0.1;  % e.g. when T is within 0.1°C of Tamb
idx = find( T <= Tamb + threshold, 1, 'first' );
if ~isempty(idx)
    x_amb = x(idx);
    t_amb = t(idx);
else
    x_amb = NaN;
    t_amb = NaN;
end

% Plot
figure;
plot(x, T, '-o', 'LineWidth', 1.5);
xlabel('Distance traveled, x (m)');
ylabel('Temperature, T (°C)');
grid on;

% Make the legend including the rate constant and x_amb
if ~isnan(x_amb)
    legendText = sprintf('k = %.4f (1/s), T reaches ≈ ambient at x = %d m', k, x_amb);
else
    legendText = sprintf('k = %.4f (1/s), ambient not reached within 1500 m', k);
end
legend(legendText, 'Location', 'best');

title('Cooling of Tea vs Distance Traveled');

% Optionally, annotate the point where ambient is reached
if ~isnan(x_amb)
    hold on;
    plot(x_amb, T(idx), 'rs', 'MarkerSize',8, 'MarkerFaceColor','r');
    text(x_amb, T(idx), sprintf('  (%.0f m, %.2f °C)', x_amb, T(idx)), ...
         'VerticalAlignment','bottom', 'HorizontalAlignment','left');
end
