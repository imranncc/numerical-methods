function review_cases()
% Run each example on the current path and print full precision results.
folder = fullfile(fileparts(mfilename('fullpath')), 'examples');
saved = path;
restore = onCleanup(@() path(saved));
addpath(folder, '-begin');
cases = dir(fullfile(folder, '*.m'));
assert(~isempty(cases), 'No examples found.');
inventory = fullfile(fileparts(folder), 'expected.txt');
if isfile(inventory)
    names = splitlines(strtrim(fileread(inventory)));
    assert(isequal(sort(string({cases.name})'), sort(string(names(:))+".m")), ...
        'review:inventory', 'Unexpected or missing example.');
end
for k = 1:numel(cases)
    [~, name] = fileparts(cases(k).name);
    assert(strcmp(which(name), fullfile(folder, cases(k).name)), ...
        'Unexpected function on path for %s', name);
    result = feval(name);
    assert(all(isfinite(result)), 'Nonfinite result in %s', name);
    fprintf('PASS %s %s\n', name, mat2str(result,17));
end
end
