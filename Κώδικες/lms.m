function [e, weights] = lms(p, step, x, d)
    N = length(x);
    w = zeros(p,1);
    e = zeros(N,1);
    weights = zeros(p,N);
    samples = zeros(p,1);

    for n = 1:N
        samples = [x(n); samples(1:end-1)]; %creating the samples 𝒙𝑛 = 𝒙(𝑛: −1: 𝑛 − 𝑝 + 1)
        d_lms = w' * samples;
        e(n) = d(n) - d_lms;
        w = w + step * e(n) * samples;
        weights(:, n) = w;
    end
end