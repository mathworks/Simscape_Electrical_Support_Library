% Copyright (C) 2026, The MathWorks, Inc.
%%

try
clf(hf1)
catch
end

hf1 = figure(1); hs1 = subplot(121);hold on

set(hf1,'Color',[1 1 1])

set(hf1,'Position',[ -1.8303e+03   1.0633e+02   1.5727e+03   8.8133e+02])


set(hs1,'Visible','off')

text(0,1.45,'A','FontSize',14,'HorizontalAlignment','center')
text(-1.45*sin(2*pi/3),1.45*cos(2*pi/3),'B','FontSize',14,'HorizontalAlignment','center')
text(-1.45*sin(-2*pi/3),1.45*cos(-2*pi/3),'C','FontSize',14,'HorizontalAlignment','center')

text(-1.45*sin(pi/6),1.45*cos(pi/6),'X','FontSize',14,'HorizontalAlignment','center')
text(-1.45*sin(pi/6+2*pi/3),1.45*cos(pi/6+2*pi/3),'Y','FontSize',14,'HorizontalAlignment','center')
text(-1.45*sin(pi/6-2*pi/3),1.45*cos(pi/6-2*pi/3),'Z','FontSize',14,'HorizontalAlignment','center')



%% outer stator circle

rO = 1.3;

thC = linspace(0,2*pi,100);

hOSC = plot(rO*cos(thC),rO*sin(thC),'k');

axis([-1.5 1.5 -1.5 1.5],'square')

%% inner stator circle

thCR = linspace(-pi/2+pi,pi/2-pi,50);
thCR1 = linspace(pi/2+pi,pi/2-pi,50);

rIC = 1.2;
dR = 0.45;

hISB = plot((rIC-dR)*cos(thCR1+pi),(rIC-dR)*sin(thCR1+pi),'k'); % bottom
hIST = plot((rIC-dR)*cos(thCR1),(rIC-dR)*sin(thCR1),'k'); % top


%% wires

rWC = [0.021 0.025 0.032 0.05 0.075 0.1 0.075 0.05 0.032 0.025 0.021]*2;

rW = 1+rWC;

wa = ([6 18 30 45 65 90 115 135 150 162 174])*pi/180;

rD = [0.005 0.01 0.015 0.02 0.03 0.06 0.03 0.02 0.015 0.01 0.005];

for lw = 6%1:numel(rWC)
    
    
    ooT = rW(lw)-dR/2+0.01;
    ooB = rW(lw)-dR/2-0.01;
    
    hTC = plot(rWC(lw)*cos(thC)+ooT*cos(90*pi/180),rWC(lw)*sin(thC)+ooT*sin(90*pi/180),'k');
    hBC = plot(rWC(lw)*cos(thC+pi/6)-ooT*cos(90*pi/180-pi/6),-rWC(lw)*sin(thC+pi/6)-ooT*sin(90*pi/180-pi/6),'k');
    hTCb = plot(rWC(lw)*cos(thC)+ooT*cos(210*pi/180),rWC(lw)*sin(thC)+ooT*sin(210*pi/180),'k');
    hBCb = plot(rWC(lw)*cos(thC+pi/6)-ooT*cos(210*pi/180-pi/6),-rWC(lw)*sin(thC+pi/6)-ooT*sin(210*pi/180-pi/6),'k');
    hTCc = plot(rWC(lw)*cos(thC)+ooT*cos(330*pi/180),rWC(lw)*sin(thC)+ooT*sin(330*pi/180),'k');
    hBCc = plot(rWC(lw)*cos(thC+pi/6)-ooT*cos(330*pi/180-pi/6),-rWC(lw)*sin(thC+pi/6)-ooT*sin(330*pi/180-pi/6),'k');
    

    % abc

    hDa = patch(rD(lw)*cos(thC)+ooT*cos(90*pi/180),rD(lw)*sin(thC)+ooT*sin(90*pi/180),'r');%set(hDa,'FaceColor',[255 165 0]/255);
    hDb = patch(rD(lw)*cos(thC)+ooT*cos(210*pi/180),rD(lw)*sin(thC)+ooT*sin(210*pi/180),'g');%set(hDb,'FaceColor',[0 158 115]/255);
    hDc = patch(rD(lw)*cos(thC)+ooT*cos(330*pi/180),rD(lw)*sin(thC)+ooT*sin(330*pi/180),'b');%set(hDc,'FaceColor',[97 100 252]/255);

    % xyz

    hDx = patch(rD(lw)*cos(thC+pi/6)+ooT*cos(90*pi/180+pi/6),rD(lw)*sin(thC+pi/6)+ooT*sin(90*pi/180+pi/6),'r');set(hDx,'FaceColor',[255 165 0]/255);
    hDy = patch(rD(lw)*cos(thC+pi/6)+ooT*cos(210*pi/180+pi/6),rD(lw)*sin(thC+pi/6)+ooT*sin(210*pi/180+pi/6),'g');set(hDy,'FaceColor',[0 158 115]/255);
    hDz = patch(rD(lw)*cos(thC+pi/6)+ooT*cos(330*pi/180+pi/6),rD(lw)*sin(thC+pi/6)+ooT*sin(330*pi/180+pi/6),'b');set(hDz,'FaceColor',[97 100 252]/255);

    % cross
    
     % hC1 = plot([rWC(lw)*cos(3*pi/4) rWC(lw)*cos(-pi/4)]-ooT*cos(90*pi/180),[rWC(lw)*sin(3*pi/4) rWC(lw)*sin(-pi/4)]-ooT*sin(90*pi/180),'Color',[255 165 0]/255,'LineWidth',3);
     % hC2 = plot([rWC(lw)*cos(5*pi/4) rWC(lw)*cos(pi/4)]-ooT*cos(90*pi/180),[rWC(lw)*sin(5*pi/4) rWC(lw)*sin(pi/4)]-ooT*sin(90*pi/180),'Color',[255 165 0]/255,'LineWidth',3);
     % hC1b = plot([rWC(lw)*cos(3*pi/4) rWC(lw)*cos(-pi/4)]-ooT*cos(210*pi/180),[rWC(lw)*sin(3*pi/4) rWC(lw)*sin(-pi/4)]-ooT*sin(210*pi/180),'Color',[0 158 115]/255,'LineWidth',3);
     % hC2b = plot([rWC(lw)*cos(5*pi/4) rWC(lw)*cos(pi/4)]-ooT*cos(210*pi/180),[rWC(lw)*sin(5*pi/4) rWC(lw)*sin(pi/4)]-ooT*sin(210*pi/180),'Color',[0 158 115]/255,'LineWidth',3);
     % hC1c = plot([rWC(lw)*cos(3*pi/4) rWC(lw)*cos(-pi/4)]-ooT*cos(330*pi/180),[rWC(lw)*sin(3*pi/4) rWC(lw)*sin(-pi/4)]-ooT*sin(330*pi/180),'Color',[97 100 252]/255,'LineWidth',3);
     % hC2c = plot([rWC(lw)*cos(5*pi/4) rWC(lw)*cos(pi/4)]-ooT*cos(330*pi/180),[rWC(lw)*sin(5*pi/4) rWC(lw)*sin(pi/4)]-ooT*sin(330*pi/180),'Color',[97 100 252]/255,'LineWidth',3);
     % 
    
end



%% inner rotor circle

rIRC = 0.5;


%% magnets

beta = 40; % magnet angle in degrees

thM = linspace(0,beta*pi/180,50)-beta*pi/180/2;

rIM = rIRC-0.5; % inner radius
rOM = rIM+0.23+0.5; % outer radius

% north

hMN = patch([0 rOM*cos(fliplr(thM)) 0],[-rOM*sin((thM(1))) rOM*sin(fliplr(thM)) rOM*sin((thM(1)))],[255 128 0]/255);

% south

hMS = patch(-[0 rOM*cos(-fliplr(thM)) 0],-[-rOM*sin(fliplr(thM(1))) rOM*sin(fliplr(thM)) rOM*sin(fliplr(thM(1)))],[97 189 252]/255);

%% flux lines

theta = linspace(0,2*pi,100);

theta1 = linspace(-0.8*pi/2,0.8*pi/2,50)-pi/2;
theta2 = linspace(-0.55*pi/2,0.55*pi/2,50)-pi/2;


hFLN1 = plot(0.7*cos(theta),0.5*sin(theta)+0.5,'k--');
hFLN2 = plot(0.6*cos(theta),0.45*sin(theta)+0.45,'k--');
hFLN3 = plot(0.8*cos(theta),0.55*sin(theta)+0.55,'k--');
hFLS1 = plot(0.7*cos(theta),0.5*sin(theta)-0.5,'k--');
hFLS2 = plot(0.6*cos(theta),0.45*sin(theta)-0.45,'k--');
hFLS3 = plot(0.8*cos(theta),0.55*sin(theta)-0.55,'k--');


hFLN4 = plot(1*cos(theta1),0.65*sin(theta1)+0.65,'k--');
hFLS4 = plot(-1*cos(theta1),-0.65*sin(theta1)-0.65,'k--');

hFLN5 = plot(1.4*cos(theta2),0.8*sin(theta2)+0.8,'k--');
hFLS5 = plot(-1.4*cos(theta2),-0.8*sin(theta2)-0.8,'k--');

% line between wires

hWL = plot([0 0],[0 rO],'k:');
hWLB = plot([0 rO*sin(-2*pi/3)],[0 rO*cos(-2*pi/3)],'k:');
hWLC = plot([0 rO*sin(2*pi/3)],[0 rO*cos(2*pi/3)],'k:');

hWLx = plot([0 rO*sin(-pi/6)],[0 rO*cos(-pi/6)],'k:');
hWLBy = plot([0 rO*sin(-2*pi/3-pi/6)],[0 rO*cos(-2*pi/3-pi/6)],'k:');
hWLCz = plot([0 rO*sin(2*pi/3-pi/6)],[0 rO*cos(2*pi/3-pi/6)],'k:');

%% flux arrows

% 
% %% flux time series

subplot(122),hBEMF = plot(0:30:360,[0 1 1 1 1 1 0 -1 -1 -1 -1 -1 0]*Inf,'r',0:30:360,[0 1 1 1 1 1 0 -1 -1 -1 -1 -1 0]*Inf,'g',0:30:360,[0 1 1 1 1 1 0 -1 -1 -1 -1 -1 0]*Inf,'b',0:30:360,[0 1 1 1 1 1 0 -1 -1 -1 -1 -1 0]*Inf,'b',0:30:360,[0 1 1 1 1 1 0 -1 -1 -1 -1 -1 0]*Inf,'b',0:30:360,[0 1 1 1 1 1 0 -1 -1 -1 -1 -1 0]*Inf,'b');grid,xlabel('rotational angle (degrees)')

set(hBEMF(1),'Color','r')
set(hBEMF(2),'Color','g')
set(hBEMF(3),'Color','b')
set(hBEMF(4),'Color',[255 165 0]/255)
set(hBEMF(5),'Color',[0 158 115]/255)
set(hBEMF(6),'Color',[97 100 252]/255)


ylabel('Voltage (pu)')
axis([0 360*2 -1.5 1.5],'square')

ha = gca;

set(ha,'FontSize',14)

set(ha,'XTick',[0 pi 2*pi 3*pi 4*pi]*180/pi)


% 
% 
%% rotate magnets

pause(2)

thRotation = linspace(0,4*pi,15000/dt); % rotation angle

vBEMFr = sin(thRotation+pi/2);
vBEMFg = sin(thRotation-2*pi/3+pi/2);
vBEMFb = sin(thRotation+2*pi/3+pi/2);

vBEMFx = sin(thRotation+pi/2-pi/6);
vBEMFy = sin(thRotation-2*pi/3+pi/2-pi/6);
vBEMFz = sin(thRotation+2*pi/3+pi/2-pi/6);

[thetaN1,rhoN1] = cart2pol(0.7*cos(theta),0.5*sin(theta)+0.5);
[thetaN2,rhoN2] = cart2pol(0.6*cos(theta),0.45*sin(theta)+0.45);
[thetaN3,rhoN3] = cart2pol(0.8*cos(theta),0.55*sin(theta)+0.55);
[thetaN4,rhoN4] = cart2pol(1*cos(theta1),0.65*sin(theta1)+0.65);
[thetaN5,rhoN5] = cart2pol(1.4*cos(theta2),0.8*sin(theta2)+0.8);

[thetaS1,rhoS1] = cart2pol(0.7*cos(theta),0.5*sin(theta)-0.5);
[thetaS2,rhoS2] = cart2pol(0.6*cos(theta),0.45*sin(theta)-0.45);
[thetaS3,rhoS3] = cart2pol(0.8*cos(theta),0.55*sin(theta)-0.55);
[thetaS4,rhoS4] = cart2pol(-1*cos(theta1),-0.65*sin(theta1)-0.65);
[thetaS5,rhoS5] = cart2pol(-1.4*cos(theta2),-0.8*sin(theta2)-0.8);


for l = 1:numel(thRotation)
     
    thMR = thM + thRotation(l);
    thML = -thRotation(l);
    thML1 = thRotation(l);
    
    theta = linspace(0,2*pi,100)+thML(1);

    % north
    
    set(hMN,'Vertices',[[rOM*sin(fliplr(thM(1)))*sin(thML(1)+pi) rOM*cos(fliplr(thMR)) rOM*sin(fliplr(thM(1)))*sin(thML(1))]' [rOM*sin(fliplr(thM(1)))*cos(thML(1)+pi) rOM*sin(fliplr(thMR)) rOM*sin(fliplr(thM(1)))*cos(thML(1))]']);

    % south
    
    set(hMS,'Vertices',[-[rOM*sin(fliplr(thM(1)))*sin(thML(1)+pi) rOM*cos(fliplr(thMR)) rOM*sin(fliplr(thM(1)))*sin(thML(1))]' -[rOM*sin(fliplr(thM(1)))*cos(thML(1)+pi) rOM*sin(fliplr(thMR)) rOM*sin(fliplr(thM(1)))*cos(thML(1))]']);

    % flux line positions
    


[XN1,YN1] = pol2cart(thetaN1-thML(1),rhoN1);
[XN2,YN2] = pol2cart(thetaN2-thML(1),rhoN2);
[XN3,YN3] = pol2cart(thetaN3-thML(1),rhoN3);
[XS1,YS1] = pol2cart(thetaS1-thML(1),rhoS1);
[XS2,YS2] = pol2cart(thetaS2-thML(1),rhoS2);
[XS3,YS3] = pol2cart(thetaS3-thML(1),rhoS3);

[XN4,YN4] = pol2cart(thetaN4-thML(1),rhoN4);
[XN5,YN5] = pol2cart(thetaN5-thML(1),rhoN5);

[XS4,YS4] = pol2cart(thetaS4-thML(1),rhoS4);
[XS5,YS5] = pol2cart(thetaS5-thML(1),rhoS5);



set(hFLN1,'XData',XN1,'YData',YN1)
set(hFLN2,'XData',XN2,'YData',YN2)
set(hFLN3,'XData',XN3,'YData',YN3)
set(hFLN4,'XData',XN4,'YData',YN4)
set(hFLN5,'XData',XN5,'YData',YN5)

set(hFLS1,'XData',XS1,'YData',YS1)
set(hFLS2,'XData',XS2,'YData',YS2)
set(hFLS3,'XData',XS3,'YData',YS3)
set(hFLS4,'XData',XS4,'YData',YS4)
set(hFLS5,'XData',XS5,'YData',YS5)

 % back EMF

    
    set(hBEMF(1),'XData',thRotation(1:l)*180/pi,'YData',vBEMFr(1:l),'LineWidth',3)
    set(hBEMF(2),'XData',thRotation(1:l)*180/pi,'YData',vBEMFg(1:l),'LineWidth',3)
    set(hBEMF(3),'XData',thRotation(1:l)*180/pi,'YData',vBEMFb(1:l),'LineWidth',3)
    
    set(hBEMF(4),'XData',thRotation(1:l)*180/pi,'YData',vBEMFx(1:l),'LineWidth',3)
    set(hBEMF(5),'XData',thRotation(1:l)*180/pi,'YData',vBEMFy(1:l),'LineWidth',3)
    set(hBEMF(6),'XData',thRotation(1:l)*180/pi,'YData',vBEMFz(1:l),'LineWidth',3)
    
    pause(0.002)
    
    drawnow
    
    
end
 
