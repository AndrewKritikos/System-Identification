function [e, weights] = rls(p, lambda, x, d)
    N = length(x);
    w = zeros(p,1);
    e = zeros(N,1);
    weights = zeros(p,N);
    samples = zeros(p,1);
    delta = 1e-3;
    P = (1/delta) * eye(p);

    for n = 1:N
        samples = [x(n); samples(1:end-1)]; %creating the samples 𝒙𝑛 = 𝒙(𝑛: −1: 𝑛 − 𝑝 + 1)
        P_samples = P * samples;

        g = P_samples / (lambda + samples' * P_samples);
        a = d(n) - w' * samples;
        e(n) = a;

        w = w + a * g;
        P = (P-g * samples' * P) / lambda;
        weights(:, n) = w;
    end
end