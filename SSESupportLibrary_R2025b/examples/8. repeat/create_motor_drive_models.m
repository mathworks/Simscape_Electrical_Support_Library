
% This script programmatically builds (in memory) parallel connected subsystems. Once built, double click a model file in the browser to open,
%  or use the open_system command.
%
% Copyright (C) 2026, The MathWorks, Inc.

load initParams

mdl = 'motor_drive_1';

nsv = [10 20 40 60 80 100]; % number of parallel connected subsystems

vert_gap = repmat([0 70*ones(1,9) 0 -70*ones(1,9)],1,max(nsv));
horz_gap = [0 repmat([zeros(1,9) 140],1,max(nsv))];

for xo = 1:numel(nsv)
tic;
    load_system(mdl)

    ns = nsv(xo);

    for x = 2:ns

        nxm1 = num2str(x-1);
        nx = num2str(x);

        srcPath = [mdl,'/S',nxm1];              % source subsystem
        copyPath = [mdl,'/S',nx];               % destination name

        % Copy block
        add_block(srcPath, copyPath);

        % Get position and move copy directly underneath with a gap
        pos = get_param(copyPath, 'Position');            % [left top right bottom]
        newPos = pos + [horz_gap(x), vert_gap(x), horz_gap(x), vert_gap(x)];
        set_param(copyPath, 'Position', newPos);

        % Get port handles
        phSrc = get_param(srcPath,'PortHandles');
        phDst = get_param(copyPath,'PortHandles');

        % Connect using port handles
        add_line(mdl, phSrc.LConn, phDst.LConn);

        % add terminator

        add_block('simulink/Sinks/Terminator',[mdl '/Terminator',nx]);
        set_param([mdl '/Terminator',nx],'Position',[(newPos(1)+newPos(3))/2 (newPos(2)+newPos(4))/2 (newPos(1)+newPos(3))/2 (newPos(2)+newPos(4))/2]+[60 -10 80 10]);
        pht = get_param([mdl '/Terminator',nx],'PortHandles');
        lst = add_line(mdl,phDst.Outport,pht.Inport);
        set(lst,'DataLogging',true)
        
    end

    new_mdl = ['motor_drive_',num2str(ns)];

    save_system(mdl,new_mdl)

    close_system(new_mdl)

    tb = toc;
    
    disp(['model with ',num2str(ns),' parallel subsystems built in ',num2str(tb),' s.' ])

end