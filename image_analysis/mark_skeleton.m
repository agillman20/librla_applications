function mark_skeleton(ax, skel_idx, n, nc, show_legend)
%MARK_SKELETON  Mark ID skeleton columns on an image axis.
%
%  mark_skeleton(ax, skel_idx, n, nc) draws a vertical line at the pixel
%  column of each skeleton column of the m x (n*nc) matrix
%  A2 = reshape(A, m, n*nc). Column j of A2 is pixel column mod(j-1, n)+1
%  in channel floor((j-1)/n)+1; lines are colored by channel (R, G, B).
%
%  mark_skeleton(..., show_legend) toggles the legend (default true).
%
%  See also: librla.id_sketch, test_image_id
%
%  SPDX-License-Identifier: MIT
%  Assisted by: Claude Code (Anthropic)

if nargin < 5
    show_legend = true;
end

colors = [1 0 0; 0 1 0; 0 0.75 1];
names = {'skeleton (R)', 'skeleton (G)', 'skeleton (B)'};

skel_idx = double(skel_idx(:));
cols = mod(skel_idx - 1, n) + 1;
chan = floor((skel_idx - 1) / n) + 1;
yl = get(ax, 'YLim');

was_held = ishold(ax);
hold(ax, 'on');
handles = [];
labels = {};
for c = 1:nc
    x = cols(chan == c)';
    if isempty(x)
        continue
    end
    h = plot(ax, [x; x], repmat(yl(:), 1, numel(x)), '-', ...
             'Color', colors(mod(c-1, 3)+1, :), 'LineWidth', 0.8);
    handles(end+1) = h(1); %#ok<AGROW>
    labels{end+1} = names{mod(c-1, 3)+1}; %#ok<AGROW>
end
if ~was_held
    hold(ax, 'off');
end

if show_legend && ~isempty(handles)
    legend(ax, handles, labels, 'Location', 'northeast');
end
end
