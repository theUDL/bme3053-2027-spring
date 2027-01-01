function e = rms_error(a, b)
%RMS_ERROR Root-mean-square difference between two arrays of the same size.
%   e = rms_error(a, b)
%   a, b : arrays with the same number of elements (same units); NaN pairs are ignored
%   e    : sqrt(mean((a - b).^2)), in the units of a and b
%   Use it to compare a method with the exact answer, a more refined result, or held-out samples.
if numel(a) ~= numel(b)
    error('rms_error: a and b must have the same number of elements (%d and %d).', numel(a), numel(b));
end
e = sqrt(mean((a(:) - b(:)).^2, 'omitnan'));
end
