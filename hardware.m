clc
clear
close all
%% 
I = imread("hoodwan.bmp");

I = transpose(rgb2gray(I));

new = zeros(1080, 1920);
array = zeros(1920*1080, 1);

fid = fopen('MyFile.txt', 'w');
for r = 1:1920
   for c = 1:1080
       fprintf(fid, "%d", I(r, c));
       fprintf(fid, ", ");
       % new(c, r) = I(c, r);
       array(1920*(r-1)+c) = I(r, c);
   end
end

fclose(fid);


figure
imagesc(new)