clear; clc; close all;


N = 1000; %1000 samples
x = randn(1,N); %wgn with mean 0 and var 1

h = [0.6, -0.2, 0.4, -0.7, 0.1]; %h system wheights
a = 1;
d = filter(h,a,x);%calculating the d(n) output


p_values = [3, 4, 5];
for k = 1:length(p_values)
    p = p_values(k);
    rd0 = sum(h.^2);
    Rx = eye(p) * 1; %Rx matrix is I
    rdx = h(1:p)' * 1;
    w_opt = Rx \ rdx %optimal weights
    e_min = rd0 - w_opt' * rdx %min error
end