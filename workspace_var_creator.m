
mdl = 'simscape_control_expecting';
load_system(mdl);                       % open or load the model
mdlWks = get_param(mdl,'ModelWorkspace');  % Simulink.ModelWorkspace object

% Create a plain numeric variable K = 3.14
mdlWks.assignin('L', 0.38);
mdlWks.assignin('mCart', 0.56719);
mdlWks.assignin('mPend', 0.03741);
% Save the variables into the model file (so they persist with the .slx)
mdlWks.saveToSource;