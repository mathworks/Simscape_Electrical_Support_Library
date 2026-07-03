
function plotHarmonics(x, fs, f0, nH)
% plotHarmonics(x, fs, f0, nH) Plot amplitudes of first nH harmonics of signal x
% Inputs:
%
%   x   - signal
%   fs  - sampling frequency (Hz)
%   f0  - fundamental frequency (Hz)
%   nH  - number of harmonics to plot
%
% Copyright (C) 2026, The MathWorks, Inc.

x = x(:);
N = length(x);

% Hann window (symmetric, length N)
n = (0:N-1).';
w = 0.5*(1 - cos(2*pi*n/(N-1)));    % symmetric Hann

xw = x .* w;

% Zero-pad to improve frequency resolution
Nfft = 2^nextpow2(max(4*N, 8));
X = fft(xw, Nfft);
freq = (0:Nfft-1)'*(fs/Nfft);

% Compute magnitude spectrum (single-sided)
mag = abs(X)/sum(w);             % normalize by window coherent gain
mag = mag(1:floor(Nfft/2)+1);
freq = freq(1:floor(Nfft/2)+1);

% Find harmonic bins and amplitudes
harmFreqs = (1:nH)*f0;
amps = zeros(size(harmFreqs));
for k = 1:length(harmFreqs)
    [~, idx] = min(abs(freq - harmFreqs(k)));
    amps(k) = mag(idx);
end

THDpct = sqrt(sum(amps(2:end).^2)) / amps(1) * 100;

% Plot
bar(1:nH, amps/amps(1));
xlabel('Harmonic number');
ylabel('Amplitude');
title(sprintf('Harmonics of %.2f Hz', f0));
title(sprintf('Harmonics (fundamental %.3g Hz)  THD = %.2f%%', f0, THDpct));
grid on;

end