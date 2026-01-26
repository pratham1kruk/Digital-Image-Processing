% Read Original Image
I = imread('cameraman.tif');  % Built-in grayscale image
I = double(I);                % Convert to double for calculation

% Size of image
[m, n] = size(I);

% Step 1: Haar transform on rows
% For each row, average and difference of adjacent pixels
H_row = zeros(m, n);
for i = 1:m
    for j = 1:2:n-1
        H_row(i, (j+1)/2)     = (I(i,j) + I(i,j+1)) / sqrt(2); % average (low)
        H_row(i, (n/2) + (j+1)/2) = (I(i,j) - I(i,j+1)) / sqrt(2); % difference (high)
    end
end

% Step 2: Haar transform on columns of the result
H = zeros(m, n);
for j = 1:n
    for i = 1:2:m-1
        H((i+1)/2, j)         = (H_row(i,j) + H_row(i+1,j)) / sqrt(2);  % average (low)
        H((m/2) + (i+1)/2, j) = (H_row(i,j) - H_row(i+1,j)) / sqrt(2);  % difference (high)
    end
end

% Step 3: Extract subbands
LL = H(1:m/2, 1:n/2);          % Approximation (low-low)
LH = H(1:m/2, n/2+1:n);        % Horizontal details (low-high)
HL = H(m/2+1:m, 1:n/2);        % Vertical details (high-low)
HH = H(m/2+1:m, n/2+1:n);      % Diagonal details (high-high)

% Display original and subbands
figure;

subplot(2,3,1);
imshow(uint8(I));
title('Original Image');

subplot(2,3,2);
imshow(mat2gray(LL));
title('LL - Approximation');

subplot(2,3,3);
imshow(mat2gray(LH));
title('LH - Horizontal Detail');

subplot(2,3,5);
imshow(mat2gray(HL));
title('HL - Vertical Detail');

subplot(2,3,6);
imshow(mat2gray(HH));
title('HH - Diagonal Detail');

% Step 4: Reconstruction

% Inverse transform on columns
H_row_rec = zeros(m, n);
for j = 1:n
    for i = 1:m/2
        H_row_rec(2*i-1, j) = (H(i,j) + H(i + m/2,j)) / sqrt(2);
        H_row_rec(2*i, j)   = (H(i,j) - H(i + m/2,j)) / sqrt(2);
    end
end

% Inverse transform on rows
I_rec = zeros(m, n);
for i = 1:m
    for j = 1:n/2
        I_rec(i, 2*j-1) = (H_row_rec(i,j) + H_row_rec(i, j + n/2)) / sqrt(2);
        I_rec(i, 2*j)   = (H_row_rec(i,j) - H_row_rec(i, j + n/2)) / sqrt(2);
    end
end

subplot(2,3,4);
imshow(uint8(I_rec));
title('Reconstructed Image');
