%Shannon-Fano
clc;
clear all;
close all;

% Read grayscale image
img = imread('cameraman.tif');

% Convert image to 1-D vector for probability calculation
img_vec = img(:);

% Find symbols and frequencies
symbols = unique(img_vec);
freq = zeros(length(symbols),1);

for i = 1:length(symbols)
    freq(i) = sum(img_vec == symbols(i));
end

% Probability of symbols
prob = freq / sum(freq);

% Keep copy for plotting (original order)
symbols_orig = symbols;
prob_orig = prob;

% Sort symbols by descending probability (for Shannon–Fano)
[prob, idx] = sort(prob, 'descend');
symbols = symbols(idx);

% Initialize codes
codes = repmat({''}, length(symbols), 1);

% Stack for Shannon–Fano coding (iterative)
stack = {};
stack{1} = struct('start',1,'end',length(prob),'prefix','');

while ~isempty(stack)

    item = stack{end};
    stack(end) = [];

    s = item.start;
    e = item.end;
    prefix = item.prefix;

    if s == e
        codes{s} = prefix;
        continue;
    end

    total = sum(prob(s:e));
    acc = 0;
    split = s;

    for i = s:e
        acc = acc + prob(i);
        if acc >= total/2
            split = i;
            break;
        end
    end

    % Push right and left partitions
    stack{end+1} = struct('start', split+1, 'end', e, 'prefix', [prefix '1']);
    stack{end+1} = struct('start', s, 'end', split, 'prefix', [prefix '0']);
end

% Display Shannon–Fano table
disp('Symbol   Probability   Code');
for i = 1:length(symbols)
    fprintf('%5d     %.5f      %s\n', symbols(i), prob(i), codes{i});
end

% Average code length
Lavg = 0;
for i = 1:length(prob)
    Lavg = Lavg + prob(i) * length(codes{i});
end

% Entropy
H = -sum(prob .* log2(prob));

fprintf('\nEntropy = %.4f bits/symbol\n', H);
fprintf('Average Code Length = %.4f bits/symbol\n', Lavg);

figure;
% Original Image
subplot(1,2,1);
imshow(img);
title('Original Grayscale Image');

% Probability Distribution
subplot(1,2,2);
stem(symbols_orig, prob_orig, 'Marker', 'none');
xlabel('Pixel Intensity');
ylabel('Probability');
title('Probability Distribution of Pixel Values');
grid on;
