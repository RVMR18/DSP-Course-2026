
% Assignment: Tire Stud Detector
% Detect metal studs using image preprocessing and connected components

clear; clc; close all;

% Image filenames
imageFiles = {'studded_tire.jpeg', 'summer_tire.jpg'};

for i = 1:numel(imageFiles)

    % ---------- 1) Read & resize ----------
    I = imread(imageFiles{i});
    I = imresize(I, 0.5);

    % ---------- 2) Convert to grayscale ----------
    if size(I, 3) == 3
        Igray = rgb2gray(I);
    else
        Igray = I;
    end

    % Convert to double for image processing
    Igray = im2double(Igray);

    % ---------- 3) Create tire mask ----------
    % Tire is darker than the background
    tireMask = Igray < 0.59;  % approximately 150/255

    % Fill holes inside the tire
    tireMask = imfill(tireMask, 'holes');

    % Remove small objects outside the tire
    tireMask = bwareaopen(tireMask, 500);

    % ---------- 4) Candidate studs ----------
    % Slight Gaussian smoothing to reduce small image noise
    Iblur = imgaussfilt(Igray, 0.8);

    % Bright points inside the tire
    cand = (Iblur > 0.78) & tireMask;  % approximately 200/255

    % Remove very small noise
    cand = bwareaopen(cand, 3);

    % ---------- 5) Connected components ----------
    CC = bwconncomp(cand);

    stats = regionprops(CC, ...
        'Area', 'Perimeter', 'Eccentricity', 'PixelIdxList');

    % ---------- 6) Filter candidates ----------
    studMask = false(size(cand));
    studCount = 0;

    % Candidate limits
    minA = 4;
    maxA = 120;
    minCirc = 0.6;
    maxEcc = 0.85;

    for k = 1:numel(stats)

        area = stats(k).Area;
        perimeter = stats(k).Perimeter;
        eccentricity = stats(k).Eccentricity;

        % Calculate circularity
        if perimeter > 0
            circularity = 4 * pi * area / perimeter^2;
        else
            circularity = 0;
        end

        % Check area, circularity and shape
        if area >= minA && area <= maxA && ...
                circularity >= minCirc && ...
                eccentricity <= maxEcc

            studCount = studCount + 1;

            % Add accepted component to final mask
            studMask(stats(k).PixelIdxList) = true;
        end
    end

    % ---------- 7) Decision rule ----------
    % More than 10 detected studs means studded tire
    isStudded = (studCount > 10);

    if isStudded
        resultText = 'STUDDED TIRE';
    else
        resultText = 'NON-STUDDED TIRE';
    end

    % Print results
    fprintf('\nImage: %s\n', imageFiles{i});
    fprintf('Detected studs: %d\n', studCount);
    fprintf('Classification: %s\n', resultText);

    % ---------- 8) Visualization ----------
    figure('Name', imageFiles{i});

    % Original image
    subplot(1,3,1);
    imshow(I);
    title(sprintf('Input: %s', imageFiles{i}), ...
        'Interpreter', 'none');

    % Candidate mask
    subplot(1,3,2);
    imshow(cand);
    title('Candidate Studs');

    % Final detection result
    subplot(1,3,3);
    imshow(I);
    hold on;

    visboundaries(studMask, 'Color', 'r', 'LineWidth', 0.7);

    title(sprintf('%s (Studs: %d)', resultText, studCount));

    hold off;

end

