% function[r_corr, betas, pval] = compare_IF_Hidx_Scimago()

%% load data
[data_table] = load_whereToPublish_data;
H_idx = data_table.HIndex;
Scimago_rank = data_table.ScimagoRank;
IF = data_table.ImpactFactor_IF_;

%% perform correlations
% H index = f(IF)
[r_corr.Hidx_f_IF, betas.Hidx_f_IF, pval.Hidx_f_IF,...
    ~, IF_sorted, Hidx_fit_IF_Sorted, r_corr_pval.Hidx_f_IF] = glm_package(IF, H_idx, 'normal');
% Scimago Rank = f(IF)
[r_corr.ScimagoRank_f_IF, betas.ScimagoRank_f_IF, pval.ScimagoRank_f_IF,...
    ~, ~, ScimagoRank_fit_IF_Sorted, r_corr_pval.ScimagoRank_f_IF] = glm_package(IF, Scimago_rank, 'normal');
% Scimago Rank = f(H index)
[r_corr.ScimagoRank_f_Hidx, betas.ScimagoRank_f_Hidx, pval.ScimagoRank_f_Hidx,...
    ~, Hidx_sorted, ScimagoRank_fit_Hidx_Sorted, r_corr_pval.ScimagoRank_f_Hidx] = glm_package(H_idx, Scimago_rank, 'normal');

%% display results
fig;

subplot(1,3,1); hold on;
scat_Hidx_f_IF = scatter(IF, H_idx);
scat_hdl_upgrade(scat_Hidx_f_IF);
fit_Hidx_f_IF = plot(IF_sorted, Hidx_fit_IF_Sorted);
fit_hdl_upgrade(fit_Hidx_f_IF);
place_r_and_pval(r_corr.Hidx_f_IF, r_corr_pval.Hidx_f_IF);
xlabel('Impact Factor (IF)');
ylabel('H index');

subplot(1,3,2); hold on;
scat_Scimago_f_IF = scatter(IF, Scimago_rank);
scat_hdl_upgrade(scat_Scimago_f_IF);
fit_ScimagoRank_f_IF = plot(IF_sorted, ScimagoRank_fit_IF_Sorted);
fit_hdl_upgrade(fit_ScimagoRank_f_IF);
place_r_and_pval(r_corr.ScimagoRank_f_IF, r_corr_pval.ScimagoRank_f_IF);
xlabel('Impact Factor (IF)');
ylabel('Scimago rank');

subplot(1,3,3); hold on;
scat_Scimago_f_Hidx = scatter(H_idx, Scimago_rank);
scat_hdl_upgrade(scat_Scimago_f_Hidx);
fit_ScimagoRank_f_Hidx = plot(Hidx_sorted, ScimagoRank_fit_Hidx_Sorted);
fit_hdl_upgrade(fit_ScimagoRank_f_Hidx);
place_r_and_pval(r_corr.ScimagoRank_f_Hidx, r_corr_pval.ScimagoRank_f_Hidx);
xlabel('H index');
ylabel('Scimago rank');

% end % function