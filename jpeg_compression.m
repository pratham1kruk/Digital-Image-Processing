% JPEG compression

clc;
clear all;
close all;

I = imread("imx.jpg");
if size(I,3) == 3
    I = rgb2gray(I);
end
I = double(I);

% JPEG standard quantization table
Q = [16 11 10 16 24 40 51 61;
     12 12 14 19 26 58 60 55;
     14 13 16 24 40 57 69 56;
     14 17 22 29 51 87 80 62;
     18 22 37 56 68 109 103 77;
     24 35 55 64 81 104 113 92;
     49 64 78 87 103 121 120 101;
     72 92 95 98 112 100 103 99];

factor = 5;      % Compression factor
Q = Q * factor;

blockSize = 8;
[m,n] = size(I);

reconstructed = zeros(m,n);
nonZeroCount = 0;   % To estimate compressed size

for i = 1:blockSize:(m-blockSize+1)
    for j = 1:blockSize:(n-blockSize+1)

        block = I(i:i+7, j:j+7);
        block = block - 128;

        dctBlock = dct2(block);
        quantBlock = round(dctBlock ./ Q);

        % Count non-zero coefficients (compression estimation)
        nonZeroCount = nonZeroCount + nnz(quantBlock);

        dequantBlock = quantBlock .* Q;
        idctBlock = idct2(dequantBlock);
        idctBlock = idctBlock + 128;

        reconstructed(i:i+7, j:j+7) = idctBlock;
    end
end

reconstructed = uint8(reconstructed);


originalSize = numel(I);          % total pixels
compressedSize = nonZeroCount;    % approx compressed data
compressionRatio = originalSize / compressedSize;

fprintf('Original Image Size (pixels): %d\n', originalSize);
fprintf('Compressed Data Size (approx): %d\n', compressedSize);
fprintf('Compression Ratio: %.2f : 1\n', compressionRatio);



figure;

subplot(1,2,1);
imshow(uint8(I));
title(sprintf('Original Image\nSize: %d pixels', originalSize));

subplot(1,2,2);
imshow(reconstructed);
title(sprintf('Reconstructed Image\nCompressed: %d values', compressedSize));
