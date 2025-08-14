function Face_Detection(BB,I)
if isempty(BB)
    %fprintf("Look at the Camera")
    Text_to_Speech('Look at the Camera',-1)
    Live_Image_Capture();
else
    figure,
    imshow(I); hold on
    for i = 1:size(BB,1)
        rectangle('Position',BB(i,:),'LineWidth',5,'LineStyle','-','EdgeColor','r');
    end
    title('Face Detection');
    hold off;


    %To detect Nose
    NoseDetect = vision.CascadeObjectDetector('Nose','MergeThreshold',16);

    Nose=step(NoseDetect,I);

    figure,
    imshow(I);hold on
    for i = 1:size(Nose,1)
        rectangle('Position',Nose(i,:),'LineWidth',4,'LineStyle','-','EdgeColor','b');
    end
    title('Nose Detection');
    hold off;



    %To detect Mouth
    MouthDetect = vision.CascadeObjectDetector('Mouth','MergeThreshold',110);

    Mouth=step(MouthDetect,I);

    figure,
    imshow(I); hold on
    for i = 1:size(Mouth,1)
    rectangle('Position',Mouth(i,:),'LineWidth',4,'LineStyle','-','EdgeColor','r');
    end
    title('Mouth Detection');
    hold off;
    a=isempty(Nose);
    b=isempty(Mouth);

    if (a==1 & b==1)
        fprintf('Mask wore properly\n')
        Text_to_Speech('Keep it up',-5)
        Text_to_Speech('Mask wore properly',0)

    elseif (a==0 & b==1)
        fprintf('Cover nose properly\n')
        Text_to_Speech('Warning',-5)
        Text_to_Speech('Cover nose properly',0)

    elseif (a==1 & b==0)
        fprintf('Cover mouth properly\n')
        Text_to_Speech('Warning',-5)
        Text_to_Speech('Cover mouth properly',0)

    else (a==0 & b==0)
        fprintf('No Mask\n')
        Text_to_Speech('Warning',-5)
        Text_to_Speech('Please wear your mask',0)

    end
end