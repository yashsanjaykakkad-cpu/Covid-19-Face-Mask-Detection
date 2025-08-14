function Live_Image_Capture()

%Detect objects using Viola-Jones Algorithm

%To detect Face
FDetect = vision.CascadeObjectDetector;

%Read the input image
webcamlist
mycam = webcam;
preview(mycam)
pause(10);
img= snapshot(mycam);
%frameSize= size(img);
imshow(img)
imagesc(img);
imwrite(img,'a.bmp');
I= imread('a.bmp');
%Returns Bounding Box values based on number of objects

BB = step(FDetect,I);
Face_Detection(BB,I)
end