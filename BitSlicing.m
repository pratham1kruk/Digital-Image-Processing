% BIT SLICING
clc;
clear all;
close all;

I = imread('cameraman.tif');

figure;
subplot(3,3,1)
imshow(I)
title('Original Image')

for k = 1:8
    subplot(3,3,k+1)
    imshow(bitget(I,k), [])
    title(['Bit Plane ', num2str(k)])
end
