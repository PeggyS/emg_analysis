function emg_analysis_draw_emg_data(app)
% part of the emg_analysis app, draw or update the data in the emg axes

cocon_flag = false;

if isprop(app, 'MVCAnalysisUIFigure')
	h_lines = findobj(app.MVCAnalysisUIFigure, '-regexp', 'Tag', 'line_.*');
elseif isprop(app, 'CoConUIFigure')
	h_lines = findobj(app.CoConUIFigure, '-regexp', 'Tag', 'line_.*');
	cocon_flag = true;
else
	return
end
if ~isempty(h_lines)
	delete(h_lines)
end

% find the bicep & tricep channel indices
% these are the channel names used for myopro (uemp) study
bicep_ind = find_channel_index(app.emg_data, 'inv_biceps');
if ~isempty(bicep_ind)
	app.UIAxes_muscle1.Tag = 'axes_inv_biceps';
	line(app.UIAxes_muscle1, app.emg_data.time, app.emg_data.data_hp_filt(bicep_ind,:), ...
		'Tag', 'line_inv_biceps_hp_filt', 'Color', [0 0.4470 0.7410 0.25])
	line(app.UIAxes_muscle1, app.emg_data.time, app.emg_data.linear_envelope(bicep_ind,:), ...
		'Tag', 'line_inv_biceps_envelope', 'Color', [0 0 0], 'LineWidth', 2, 'Visible', 'on')
	ylabel(app.UIAxes_muscle1, strrep(app.emg_data.chanlocs(bicep_ind).labels, '_', ' '))
end
tricep_ind = find_channel_index(app.emg_data, 'inv_triceps');
if ~isempty(tricep_ind)
	app.UIAxes_muscle2.Tag = 'axes_inv_triceps';
	line(app.UIAxes_muscle2, app.emg_data.time, app.emg_data.data_hp_filt(tricep_ind,:), ...
		'Tag', 'line_inv_triceps_hp_filt', 'Color', [0 0.4470 0.7410 0.25])
	line(app.UIAxes_muscle2, app.emg_data.time, app.emg_data.linear_envelope(tricep_ind,:), ...
		'Tag', 'line_inv_triceps_envelope', 'Color', [0 0 0], 'LineWidth', 2, 'Visible', 'on')
	ylabel(app.UIAxes_muscle2, strrep(app.emg_data.chanlocs(tricep_ind).labels, '_', ' '))
end
% and uninv muscles
uninv_biceps_ind = find_channel_index(app.emg_data, 'uninv_biceps');
if isprop(app, 'UIAxes_muscle3')
	if ~isempty(uninv_biceps_ind)
		app.UIAxes_muscle3.Tag = 'axes_uninv_biceps';
		line(app.UIAxes_muscle3, app.emg_data.time, app.emg_data.data_hp_filt(uninv_biceps_ind,:), ...
			'Tag', 'line_uninv_biceps_hp_filt', 'Color', [0 0.4470 0.7410 0.25])
		line(app.UIAxes_muscle3, app.emg_data.time, app.emg_data.linear_envelope(uninv_biceps_ind,:), ...
			'Tag', 'line_uninv_biceps_envelope', 'Color', [0 0 0], 'LineWidth', 2, 'Visible', 'on')
		ylabel(app.UIAxes_muscle3, strrep(app.emg_data.chanlocs(uninv_biceps_ind).labels, '_', ' '))
	end
end
uninv_triceps_ind = find_channel_index(app.emg_data, 'uninv_triceps');
if isprop(app, 'UIAxes_muscle4')
	if ~isempty(uninv_triceps_ind)
		app.UIAxes_muscle4.Tag = 'axes_uninv_triceps';
		line(app.UIAxes_muscle4, app.emg_data.time, app.emg_data.data_hp_filt(uninv_triceps_ind,:), ...
			'Tag', 'line_uninv_triceps_hp_filt', 'Color', [0 0.4470 0.7410 0.25])
		line(app.UIAxes_muscle4, app.emg_data.time, app.emg_data.linear_envelope(uninv_triceps_ind,:), ...
			'Tag', 'line_uninv_triceps_envelope', 'Color', [0 0 0], 'LineWidth', 2, 'Visible', 'on')
		ylabel(app.UIAxes_muscle4, strrep(app.emg_data.chanlocs(uninv_triceps_ind).labels, '_', ' '))
	end
end
if cocon_flag == true
	% use downsampled time & linear envelope, if present
	if isfield(app.emg_data, 'time_downsampled')
		t = app.emg_data.time_downsampled;
	else
		t = app.emg_data.time;
	end
		
	if isfield(app.emg_data, 'linear_envelope_downsampled')
		data = app.emg_data.linear_envelope_downsampled;
	else
		data = app.emg_data.linear_envelope;
	end
	
	if app.FingerExtendButton.Value == 1
		% finger data
		line(app.UIAxes_cci, t, data(fingflex_ind,:), ...
			'Tag', 'line_cci_fingerflexors', 'Color', [0 0 0.9], 'LineWidth', 1)
		line(app.UIAxes_cci, t, data(fingextens_ind,:), ...
			'Tag', 'line_cci_fingerextensors', 'Color', [0.9 0 0], 'LineWidth', 1)
	else

		% draw bicep & tricep envelope data
		line(app.UIAxes_cci, t, data(bicep_ind,:), ...
			'Tag', 'line_cci_bicep', 'Color', [0 0 0.9], 'LineWidth', 1)
		line(app.UIAxes_cci, t, data(tricep_ind,:), ...
			'Tag', 'line_cci_tricep', 'Color', [0.9 0 0], 'LineWidth', 1)
	end
	% adjust ylims of bicep & tricep axes
	ymin = min(app.emg_data.linear_envelope(bicep_ind,:));
	ymax = max(app.emg_data.linear_envelope(bicep_ind,:));
% 	app.UIAxes_bicep.YLim = [ymin ymax];
	ymin = min(app.emg_data.linear_envelope(tricep_ind,:));
	ymax = max(app.emg_data.linear_envelope(tricep_ind,:));
% 	app.UIAxes_tricep.YLim = [ymin ymax];
	% ylims of cci
 	app.UIAxes_cci.YLim = [0 100];
end


return
end