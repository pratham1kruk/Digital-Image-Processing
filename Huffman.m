clc;
clear all;
close all;

% Read grayscale image
img = imread('cameraman.tif');
img_vec = img(:);

% Find symbols and frequencies
symbols = unique(img_vec);
freq = zeros(length(symbols),1);

for i = 1:length(symbols)
    freq(i) = sum(img_vec == symbols(i));
end

% Probability of symbols
prob = freq / sum(freq);

% Keep original for plotting
symbols_orig = symbols;
prob_orig = prob;

% HUFFMAN CODING

% Create Huffman dictionary (built-in, but logic is Huffman)
dict = huffmandict(symbols, prob);

% Display Huffman codes
disp('Symbol   Probability   Huffman Code');
for i = 1:length(dict)
    fprintf('%5d     %.5f      %s\n', ...
        dict{i,1}, prob(symbols == dict{i,1}), num2str(dict{i,2}));
end

% Average code length
Lavg = 0;
for i = 1:length(dict)
    p = prob(symbols == dict{i,1});
    Lavg = Lavg + p * length(dict{i,2});
end

% Entropy
H = -sum(prob .* log2(prob));

fprintf('\nEntropy = %.4f bits/symbol\n', H);
fprintf('Average Code Length (Huffman) = %.4f bits/symbol\n', Lavg);


figure;

% Original Image
subplot(1,2,1);
imshow(img);
title('Original Grayscale Image');

% Probability Distribution (clean – no markers)
subplot(1,2,2);
stem(symbols_orig, prob_orig, 'Marker', 'none');
xlabel('Pixel Intensity');
ylabel('Probability');
title('Probability Distribution of Pixel Values');
grid on;
