%% system identification with LMS

clear; clc; close all;


N = 1000; %1000 samples
x = randn(1,N); %wgn with mean 0 and var 1

%h = [0.6, -0.2, 0.4, -0.7, 0.1]; %h system wheights
a = 1;


f_length = [3, 4, 5];

for k=1:length(f_length)
    flength = f_length(k);
    fprintf("Filter with length %d\n", flength);
    max_step = 2 / (flength * 1);
    filter_step = [0.1 * max_step, 0.01 * max_step];
    for s = 1:length(filter_step)
        step = filter_step(s);
    
        total_squared_error = zeros(N,1);
        saved_weights = [];
        b_trajectory = zeros(1, N);

    
        for i = 1:100
            x = randn(1,N); %wgn with mean 0 and var 1
            d = zeros(1, N); %output of the system

            for n = 1:N

                if n <= 500
                    b_n = 100;
                else
                    b_n = 0;
                end

                if i == 1
                    b_trajectory(n) = b_n;
                end

                h = [b_n; -0.2; 0.4; -0.7; 0.1];
                
                out = 0;
                for j = 1:5
                    if n-(j-1) > 0
                        out = out + h(j) * x(n - (j - 1));
                    end
                end
                d(n) = out;
            end
                [e, wheights] = lms(flength, step, x, d);
                total_squared_error = total_squared_error + (e.^2);
                if i == 1
                    saved_weights = wheights; %save weights of the 1st implementation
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
        hold on;
        
        % Σχεδίαση της ΠΡΑΓΜΑΤΙΚΗΣ πορείας του 1ου βάρους (Μαύρη διακεκομμένη)
        plot(b_trajectory, '--', 'LineWidth', 1.5, 'MarkerFaceColor',[1 0.5 0]);
        
        % Σχεδίαση των ΕΚΤΙΜΩΜΕΝΩΝ βαρών
        % Το saved_weights(1,:) είναι το w0 που προσπαθεί να πιάσει το b(n)
        plot(saved_weights', 'LineWidth', 1.0); 
        
        % Σχεδίαση των σταθερών βαρών (h2, h3...) με yline
        % Τα h(2:end) είναι σταθερά: [-0.2, 0.4, -0.7, 0.1]
        h_static = [-0.2, 0.4, -0.7, 0.1];
        colors = get(gca, 'ColorOrder');
        
        limit = min(flength, 5);
        for j = 2:limit % Ξεκινάμε από το 2ο βάρος
             yline(h_static(j-1), ':', 'Color', colors(j+1,:), 'LineWidth', 1.5);
        end
    
        title(sprintf('Εξέλιξη βαρών με μήκος %d (1η υλοποίηση)', flength));
        xlabel('Iterations'); ylabel('Weights');
        grid on;
        hold off;
    end
end

%% system identification with NLMS

clear; clc; close all;


N = 1000; %1000 samples
x = randn(1,N); %wgn with mean 0 and var 1

%h = [0.6, -0.2, 0.4, -0.7, 0.1]; %h system wheights
a = 1;


f_length = [3, 4, 5];

for k=1:length(f_length)
    flength = f_length(k);
    fprintf("Filter with length %d\n", flength);
      b = [0.2, 0.5, 0.9];
    for s = 1:length(b)
        beta = b(s);
    
        total_squared_error = zeros(N,1);
        saved_weights = [];
        b_trajectory = zeros(1, N);

    
        for i = 1:100
            x = randn(1,N); %wgn with mean 0 and var 1
            d = zeros(1, N); %output of the system

            for n = 1:N
                if n <= 500
                    b_n = 100;
                else
                    b_n = 0;
                end

                if i == 1
                    b_trajectory(n) = b_n;
                end

                h = [b_n; -0.2; 0.4; -0.7; 0.1];
                
                out = 0;
                for j = 1:5
                    if n-(j-1) > 0
                        out = out + h(j) * x(n - (j - 1));
                    end
                end
                d(n) = out;
            end
                [e, wheights] = nlms(flength, beta, x, d);
                total_squared_error = total_squared_error + (e.^2);
                if i == 1
                    saved_weights = wheights; %save weights of the 1st implementation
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
        hold on;
        
        % Σχεδίαση της ΠΡΑΓΜΑΤΙΚΗΣ πορείας του 1ου βάρους (Μαύρη διακεκομμένη)
        plot(b_trajectory, '--', 'LineWidth', 1.5, 'MarkerFaceColor',[1 0.5 0]);
        
        % Σχεδίαση των ΕΚΤΙΜΩΜΕΝΩΝ βαρών
        % Το saved_weights(1,:) είναι το w0 που προσπαθεί να πιάσει το b(n)
        plot(saved_weights', 'LineWidth', 1.0); 
        
        % Σχεδίαση των σταθερών βαρών (h2, h3...) με yline
        % Τα h(2:end) είναι σταθερά: [-0.2, 0.4, -0.7, 0.1]
        h_static = [-0.2, 0.4, -0.7, 0.1];
        colors = get(gca, 'ColorOrder');
        
        limit = min(flength, 5);
        for j = 2:limit % Ξεκινάμε από το 2ο βάρος
             yline(h_static(j-1), ':', 'Color', colors(j+1,:), 'LineWidth', 1.5);
        end
    
        title(sprintf('Εξέλιξη βαρών με μήκος %d (1η υλοποίηση)', flength));
        xlabel('Iterations'); ylabel('Weights');
        grid on;
        hold off;
    end
end

%% system identification with RLS


clear; clc; close all;


N = 1000; %1000 samples
x = randn(1,N); %wgn with mean 0 and var 1

%h = [0.6, -0.2, 0.4, -0.7, 0.1]; %h system wheights
a = 1;


f_length = [3, 4, 5];

for k=1:length(f_length)
    flength = f_length(k);
    fprintf("Filter with length %d\n", flength);
     lambda = [1, 0.9];
    for s = 1:length(lambda)
        l = lambda(s);
        total_squared_error = zeros(N,1);
        saved_weights = [];
        b_trajectory = zeros(1, N);

    
        for i = 1:100
            x = randn(1,N); %wgn with mean 0 and var 1
            d = zeros(1, N); %output of the system

            for n = 1:N
                if n <= 500
                    b_n = 100;
                else
                    b_n = 0;
                end

                if i == 1
                    b_trajectory(n) = b_n;
                end

                h = [b_n; -0.2; 0.4; -0.7; 0.1];
                
                out = 0;
                for j = 1:5
                    if n-(j-1) > 0
                        out = out + h(j) * x(n - (j - 1));
                    end
                end
                d(n) = out;
            end
                [e, wheights] = rls(flength,l,x,d);
                total_squared_error = total_squared_error + (e.^2);
                if i == 1
                    saved_weights = wheights; %save weights of the 1st implementation
                end
            end
        
    
        avg_mse = total_squared_error / 100;
        mse_in_db = 10 * log10(avg_mse);
        
        figure;
        subplot(2,1,1);
        plot(mse_in_db) % db of the error squared
        title(sprintf("Καμπύλη Μάθησης με μήκος %d και λ = %.1f", flength, lambda(s)));
        xlabel('Iterations');
        ylabel('dB');
        grid on;
    
        subplot(2,1,2);
        hold on;
        
        
        plot(b_trajectory, '--', 'LineWidth', 1.5, 'MarkerFaceColor',[1 0.5 0]);

        plot(saved_weights', 'LineWidth', 1.0); 
      
        h_static = [-0.2, 0.4, -0.7, 0.1];
        colors = get(gca, 'ColorOrder');
        
        limit = min(flength, 5);
        for j = 2:limit 
             yline(h_static(j-1), ':', 'Color', colors(j+1,:), 'LineWidth', 1.5);
        end
    
        title(sprintf('Εξέλιξη βαρών με μήκος %d (1η υλοποίηση)', flength));
        xlabel('Iterations'); ylabel('Weights');
        grid on;
        hold off;
    end
end

%% Algorithms compare

clear; clc; close all;


N = 1000; %1000 samples
x = randn(1,N); %wgn with mean 0 and var 1

h = [0.6, -0.2, 0.4, -0.7, 0.1]; %h system wheights
a = 1;


f_length = [3, 4, 5];

b = [0.2, 0.5, 0.9];

for k = 1:length(f_length)
    flength = f_length(k);
    fprintf("Filter with length %d\n", flength);

    max_step = 2 / (flength * 1);
    filter_step = [0.1 * max_step, 0.01 * max_step];

    lambda = [1, 0.9];

    mse_lms = zeros(length(filter_step),N);
    mse_nlms = zeros(length(b), N);
    mse_rls = zeros(length(lambda), N);

    weights_lms = [];
    weights_nlms = [];
    weights_rls = [];

    for i = 1:100
            x = randn(1,N); %wgn with mean 0 and var 1
            d = zeros(1, N); %output of the system

            for n = 1:N
                if n <= 500
                    b_n = 100;
                else
                    b_n = 0;
                end

                if i == 1
                    b_trajectory(n) = b_n;
                end

                h = [b_n; -0.2; 0.4; -0.7; 0.1];
                
                out = 0;
                for j = 1:5
                    if n-(j-1) > 0
                        out = out + h(j) * x(n - (j - 1));
                    end
                end
                d(n) = out;
            end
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