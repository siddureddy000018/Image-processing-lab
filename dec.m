clc;
clear;
close all;

%%Load Encoded File
load('encoded_image.mat');

header = encoded.header;
img_quant = encoded.data;
N = encoded.size;

%%Decode Header
spatial_index = bitshift(header, -2);
intensity_index = bitand(header, 3);

%%Decode Parameters
resolutions = [100 200 400 800];
bit_depths = [1 2 4 8];

N = resolutions(spatial_index + 1);
b = bit_depths(intensity_index + 1);
L = 2^b;


img_reconstructed = double(img_quant) * (256 / L);
img_reconstructed = uint8(img_reconstructed);


figure;
imshow(img_reconstructed);
title(['Reconstructed Image: ', ...
       num2str(N), 'x', num2str(N), ...
       ', ', num2str(b), '-bit']);
