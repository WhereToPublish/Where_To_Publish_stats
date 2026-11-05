function[APCs] = APC_extraction(data_table)
% [APCs] = APC_extraction(data_table)
% APC_extraction extracts the Article Processing Charges (APCs) from the
% data_table structure extracted from the WhereToPublish.csv

% 1) extract APC cell
APCs_cell = data_table.APC___;

% 2) remove the year of the APC extraction and convert the cell into a
% number
APCs = NaN(size(APCs_cell));
for i = 1:size(APCs_cell,1)
    if ismember(' ',APCs_cell{i}) || ismember('(',APCs_cell{i}) % APC + year of APC (e.g., '4000 (2025)') => extract only the APC and ignore the rest
        APCs(i) = str2double(extractBefore(APCs_cell(i), ' '));
    elseif isempty(APCs_cell{i}) % no data: empty cell => NaN
        APCs(i) = NaN;
    else % just APC (e.g., '4000') => convert to number
        APCs(i) = str2double(APCs_cell{i});
    end
end

end % function