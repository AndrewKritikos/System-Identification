%% declare the piecwise stationary wgn
clear; clc; close all;


N = 1000; %1000 samples

h = [0.6, -0.2, 0.4, -0.7, 0.1]; %h system wheights

%lengths of the stationarity
L1 = 300; % 0 <= n <= 300
L2 = 300; % 300 < n <= 600
L3 = 400; % 600 < n <= 1000

%variances for each piece
var1 = 0.1; % variance for L1
var2 = 5; % variance for L2
var3 = 1; % variance for L3

%wgn for each peace with the wanted variance
x1 = sqrt(var1) * randn(1,L1);
x2 = sqrt(var2) * randn(1,L2);
x3 = sqrt(var3) * randn(1,L3);

x = [x1, x2, x3];
figure;
plot(x);
title(sprintf('Σήμα εισόδου μεταβαλλόμενης διασποράς'));
        xlabel('Iterations');
        ylabel('Πλάτος');
        grid on;

f_length = [3, 4, 5];

%% system identification with LMS

clear; clc; close all;


N = 1000; %1000 samples

h = [0.6, -0.2, 0.4, -0.7, 0.1]; %h system wheights

%lengths of the stationarity
L1 = 300; % 0 <= n <= 300
L2 = 300; % 300 < n <= 600
L3 = 400; % 600 < n <= 1000

%variances for each piece
var1 = 0.1; % variance for L1
var2 = 5; % variance for L2
var3 = 1; % variance for L3

f_length = [3, 4, 5];

for k=1:length(f_length)
    flength = f_length(k);
    fprintf("Filter with length %d\n", flength);
    max_step = 2 / (flength * 5);
    filter_step = [0.1 * max_step, 0.01 * max_step];
    for s = 1:length(filter_step)
        step = filter_step(s);
    
        total_squared_error = zeros(N,1);
        saved_wheights = [];
    
        for i = 1:100
           

            x1 = sqrt(var1) * randn(1,L1);
            x2 = sqrt(var2) * randn(1,L2);
            x3 = sqrt(var3) * randn(1,L3);
            x = [x1, x2, x3]; % Reconstruct the piecewise stationary WGN

            d = filter(h,1,x);
            [e, wheights] = lms(flength, step, x, d);
            total_squared_error = total_squared_error + (e.^2);
            if i == 1
                saved_wheights = wheights; %save weights of the 1st implementation
            end
        end
    
        avg_mse = total_squared_error / 100;
        mse_in_db = 10 * log10(avg_mse);
        
        figure;
        subplot(2,1,1);
        plot(mse_in_db) % db of the error squared
        title(sprintf('Καμπύλη Μάθησης με μήκος %d και βήμα %d', flength, step));
        xlabel('Iterations');
        ylabel('dB');
        grid on;
    
        subplot(2,1,2);
        plot(saved_wheights', 'LineWidth', 1.2) % db of the error squared
        hold on;
        
        colors = get(gca, 'ColorOrder');
        limit = min(flength, length(h));
        for i = 1:limit
            yline(h(i), '--', 'Color', colors(i,:), 'LineWidth', 1.5);
        end
    
        title(sprintf('Εξέλιξη βαρών με μήκος %d (1η υλοποίηση)', flength));
        xlabel('Iterations');
        ylabel('Weights');
        grid on;
    end

end

%% system identification with NLMS

clear; clc; close all;


N = 1000; %1000 samples

h = [0.6, -0.2, 0.4, -0.7, 0.1]; %h system wheights

%lengths of the stationarity
L1 = 300; % 0 <= n <= 300
L2 = 300; % 300 < n <= 600
L3 = 400; % 600 < n <= 1000

%variances for each piece
var1 = 0.1; % variance for L1
var2 = 5; % variance for L2
var3 = 1; % variance for L3

f_length = [3, 4, 5];


for k=1:length(f_length)
    flength = f_length(k);
    fprintf("Filter with length %d\n", flength);
    b = [0.2, 0.5, 0.9];
    for s = 1:length(b)
        beta = b(s);
    
        total_squared_error = zeros(N,1);
        saved_wheights = [];
    
        for i = 1:100
            x1 = sqrt(var1) * randn(1,L1);
            x2 = sqrt(var2) * randn(1,L2);
            x3 = sqrt(var3) * randn(1,L3);
            x = [x1, x2, x3]; % Reconstruct the piecewise stationary WGN

            d = filter(h,1,x);
            [e, wheights] = nlms(flength, beta, x, d);
            total_squared_error = total_squared_error + (e.^2);
            if i == 1
                saved_wheights = wheights; %save weights of the 1st implementation
            end
        end
    
        avg_mse = total_squared_error / 100;
        mse_in_db = 10 * log10(avg_mse);
        
        figure;
        subplot(2,1,1);
        plot(mse_in_db) % db of the error squared
        title(sprintf('Καμπύλη Μάθησης με μήκος %d και β %d', flength, beta));
        xlabel('Iterations');
        ylabel('dB');
        grid on;
    
        subplot(2,1,2);
        plot(saved_wheights', 'LineWidth', 1.2) % db of the error squared
        hold on;
        
        colors = get(gca, 'ColorOrder');
        limit = min(flength, length(h));
        for i = 1:limit
            yline(h(i), '--', 'Color', colors(i,:), 'LineWidth', 1.5);
        end
    
        title(sprintf('Εξέλιξη βαρών με μήκος %d (1η υλοποίηση)', flength));
        xlabel('Iterations');
        ylabel('Weights');
        grid on;
    end

end

%%  system identification with RLS


clear; clc; close all;


N = 1000; %1000 samples

h = [0.6, -0.2, 0.4, -0.7, 0.1]; %h system wheights

%lengths of the stationarity
L1 = 300; % 0 <= n <= 300
L2 = 300; % 300 < n <= 600
L3 = 400; % 600 < n <= 1000

%variances for each piece
var1 = 0.1; % variance for L1
var2 = 5; % variance for L2
var3 = 1; % variance for L3

f_length = [3, 4, 5];


for k=1:length(f_length)
    flength = f_length(k);
    fprintf("Filter with length %d\n", flength);
    lambda = [1, 0.9];
    for s = 1:length(lambda)
        l = lambda(s);
    
        total_squared_error = zeros(N,1);
        saved_wheights = [];
    
        for i = 1:100
            x1 = sqrt(var1) * randn(1,L1);
            x2 = sqrt(var2) * randn(1,L2);
            x3 = sqrt(var3) * randn(1,L3);
            x = [x1, x2, x3]; % Reconstruct the piecewise stationary WGN

            d = filter(h,1,x);
            [e, wheights] = rls(flength,l,x,d);
            total_squared_error = total_squared_error + (e.^2);
            if i == 1
                saved_wheights = wheights; %save weights of the 1st implementation
            end
        end
    
        avg_mse = total_squared_error / 100;
        mse_in_db = 10 * log10(avg_mse);
        
        figure;
        subplot(2,1,1);
        plot(mse_in_db, 'LineWidth', 1) % db of the error squared
        title(sprintf("Καμπύλη Μάθησης με μήκος %d και λ = %.1f", flength, lambda(s)));
        xlabel('Iterations');
        ylabel('dB');
        grid on;
    
        subplot(2,1,2);
        plot(saved_wheights', 'LineWidth', 1.2) % db of the error squared
        hold on;
        
        colors = get(gca, 'ColorOrder');
        limit = min(flength, length(h));
        for i = 1:limit
            yline(h(i), '--', 'Color', colors(i,:), 'LineWidth', 1.5);
        end
    
        title(sprintf('Εξέλιξη βαρών με μήκος %d (1η υλοποίηση)', flength));
        xlabel('Iterations');
        ylabel('Weights');
        grid on;
    end

end

%% Algorithms compare

clear; clc; close all;


N = 1000; %1000 samples

h = [0.6, -0.2, 0.4, -0.7, 0.1]; %h system wheights

%lengths of the stationarity
L1 = 300; % 0 <= n <= 300
L2 = 300; % 300 < n <= 600
L3 = 400; % 600 < n <= 1000

%variances for each piece
var1 = 0.1; % variance for L1
var2 = 5; % variance for L2
var3 = 1; % variance for L3

f_length = [3, 4, 5];

b = [0.2, 0.5, 0.9];

for k = 1:length(f_length)
    flength = f_length(k);
    fprintf("Filter with length %d\n", flength);

    max_step = 2 / (flength * 5);
    filter_step = [0.1 * max_step, 0.01 * max_step];

    lambda = [1, 0.9];

    mse_lms = zeros(length(filter_step),N);
    mse_nlms = zeros(length(b), N);
    mse_rls = zeros(length(lambda), N);

    weights_lms = [];
    weights_nlms = [];
    weights_rls = [];

    for i = 1:100
        x1 = sqrt(var1) * randn(1,L1);
            x2 = sqrt(var2) * randn(1,L2);
            x3 = sqrt(var3) * randn(1,L3);
            x = [x1, x2, x3]; % Reconstruct the piecewise stationary WGN

            d = filter(h,1,x);

        for s = 1:length(filter_step) %running lms
            [e, weights] = lms(flength, filter_step(s),x,d);
            mse_lms(s, :) = mse_lms(s, :) + (e'.^2); % accumulate MSE for LMS

            if i == 1 && s == 2
                weights_lms = weights;
            end
        end
            
        for s = 1:length(b) %running nlms
            [e, weights] = nlms(flength, b(s),x,d);
            mse_nlms(s, :) = mse_nlms(s, :) + (e'.^2); % accumulate MSE for NLMS

            if i == 1 && s == 3
                weights_nlms = weights;
            end
        end

        for s = 1:length(lambda) %running rls
            [e, weights] = rls(flength, lambda(s),x,d);
            mse_rls(s, :) = mse_rls(s, :) + (e'.^2); % accumulate MSE for RLS

            if i == 1 && s == 1
                weights_rls = weights;
            end
        end
    end

    mse_lms_db = 10 * log10(mse_lms ./ 100);
    mse_nlms_db = 10 * log10(mse_nlms ./ 100);
    mse_rls_db = 10 * log10(mse_rls ./ 100);

    figure('Name', sprintf('Σύγκριση για μήκος %d', k));
    hold on;
    grid on;

    plot(mse_lms_db(1,:), 'y-', 'LineWidth', 1, 'DisplayName', 'LMS μ = 0.1 * μmax');
    plot(mse_lms_db(2,:), 'y:', 'LineWidth', 1, 'DisplayName', 'LMS μ = 0.01 * μmax');

    plot(mse_nlms_db(1,:), 'm-', 'LineWidth', 1, 'DisplayName', 'NLMS β = 0.2');
    plot(mse_nlms_db(2,:), 'm:', 'LineWidth', 1, 'DisplayName', 'NLMS β = 0.5');
    plot(mse_nlms_db(3,:), 'm--', 'LineWidth', 1, 'DisplayName', 'NLMS β = 0.9');

    plot(mse_rls_db(1,:), 'b-', 'LineWidth', 1, 'DisplayName', 'RLS λ = 1.0');
    plot(mse_rls_db(2,:), 'b:', 'LineWidth', 1, 'DisplayName', 'RLS λ = 0.9');


    legend

end