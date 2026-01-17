clc;
clear;
close all;

%%Read Image
img = imread('merc.png');  
    img = rgb2gray(img);
end


[H, W] = size(img);
side = min(H, W);
startRow = floor((H - side)/2) + 1;
startCol = floor((W - side)/2) + 1;
img_sq = img(startRow:startRow+side-1, startCol:startCol+side-1);

%%User Selection

resolutions = [100 200 400 800];
disp('Select Spatial Resolution:');
disp('0: 100x100');
disp('1: 200x200');
disp('2: 400x400');
disp('3: 800x800');
spatial_index = input('Enter choice (0-3): ');


disp('Select Intensity Resolution:');
disp('0: 1-bit (2 levels)');
disp('1: 2-bit (4 levels)');
disp('2: 4-bit (16 levels)');
disp('3: 8-bit (256 levels)');
intensity_index = input('Enter choice (0-3): ');


N = resolutions(spatial_index + 1);
img_resized = imresize(img_sq, [N N]);


bit_depths = [1 2 4 8];
b = bit_depths(intensity_index + 1);
L = 2^b;

img_quant = floor(double(img_resized) / 256 * L);
img_quant(img_quant == L) = L - 1;


header = bitshift(spatial_index, 2) + intensity_index;


encoded.header = header;
encoded.data = uint8(img_quant);
encoded.size = N;

save('encoded_image.mat', 'encoded');

disp('Image encoded and saved successfully.');
