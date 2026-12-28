function line = us_swift_center_bf(channelRf, fs, c0, pitch, focalNumberRx)
%US_SWIFT_CENTER_BF Canal central de BFangle(...,'rect',F#Rx,0).
% channelRf: [muestra temporal, elemento Rx]. Esta función se copia al
% script autónomo de la GUI para que el cluster no dependa de otros .m.

[sampleCount, channelCount] = size(channelRf);
centerIndex = floor(channelCount / 2) + 1;
sampleSpacing = c0 / fs / 2;
line = zeros(sampleCount, 1);

for sample = 1:sampleCount
    % BFangle usa el índice MATLAB de la muestra, empezando en uno.
    Z = sample * sampleSpacing;
    halfAperture = min(floor(Z / (2 * focalNumberRx * pitch)), ...
        floor(channelCount / 2));
    offsets = -halfAperture:halfAperture;
    channels = centerIndex + offsets;
    delays = round((Z + sqrt(Z^2 + (offsets .* pitch).^2)) / c0 * fs);
    valid = channels >= 1 & channels <= channelCount & ...
        delays >= 1 & delays <= sampleCount;
    if any(valid)
        indices = sub2ind(size(channelRf), delays(valid), channels(valid));
        line(sample) = sum(channelRf(indices));
    end
end
end
