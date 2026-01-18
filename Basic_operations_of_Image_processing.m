%Basic operations of Image processing

clc;
clear all;
close all;

% Read Original Image
I = imread('imx.jpg');

% ---------------- CONVERSIONS ----------------
Ig = rgb2gray(I);          % Convert to Grayscale

% Conversion to Red colour Image
Ired = I;
Ired(:,:,2) = 0;
Ired(:,:,3) = 0;

% Conversion to Green colour Image
Ign = I;
Ign(:,:,1) = 0;
Ign(:,:,3) = 0;

% Conversion to Blue colour Image
Iblu = I;
Iblu(:,:,1) = 0;
Iblu(:,:,2) = 0;

% Converion to Black & White (Binary Image)
Ibw = Ig > 100;
Ibw = uint8(Ibw) * 255;

% ---------------- DISPLAY USING SUBPLOT ----------------
figure;

subplot(2,3,1);
imshow(I);
title('Original Image');

subplot(2,3,2);
imshow(Ig);
title('Grayscale Image');

subplot(2,3,3);
imshow(Ired);
title('Red Channel');

subplot(2,3,4);
imshow(Ign);
title('Green Channel');

subplot(2,3,5);
imshow(Iblu);
title('Blue Channel');

subplot(2,3,6);
imshow(Ibw);
title('Black & White Image');
