%%
% Copyright (C) 2026, The MathWorks, Inc.

try

    clf(hf3)

catch
end

dt1 = 5;
time = omega.Time(1:dt1:end);
w1 = (omega.Data - 30)/5;
w1(w1 <= 0) = 0;
w1(w1 >= 10) = 10;

no_steps = 250/dt;

Iabc1 = [zeros(no_steps,3);Iabc.Data(1:dt1:end,:)/400];
Ixyz1 = [zeros(no_steps,3);Ixyz.Data(1:dt1:end,:)/400];


w1 = [zeros(no_steps,1);w1(1:dt1:end)]-8;

hf3 = figure(3); 
hold on

set(hf3,'Color',[1 1 1])

set(hf3,'Position',[138         126        2263        1134])

ha = gca;
set(ha,'Visible','off')

%% Time-series plots

% speed


x1 = linspace(35,60,no_steps);

plot([35 60],[-8 -8],'k',[35 35],[-8 2],'k',[60 60],[-8 2],'k',[35 60],[2 2],'k')

plot([35 60],[-12 -12],'k',[35 35],[-12 -24],'k',[60 60],[-12 -24],'k',[35 60],[-24 -24],'k')

hw = plot(x1,w1(1:no_steps),'Color','m','Linewidth',2);
hiabc = plot(x1,Iabc1(1:no_steps,:)-18);
hixyz = plot(x1,Ixyz1(1:no_steps,:)-18);


plot([35 60],[-18 -18],'k--')



%% Upper Drive


rr = [255 128 0]/255;
gg = [107 150 61]/255;
bb = [97 189 252]/255;

set(hiabc(1),'Color','r','LineWidth',2)
set(hiabc(2),'Color','g','LineWidth',2)
set(hiabc(3),'Color','b','LineWidth',2)
set(hixyz(1),'Color',rr,'LineWidth',2)
set(hixyz(2),'Color',gg,'LineWidth',2)
set(hixyz(3),'Color',bb,'LineWidth',2)



% DC source

plot([-3 -3]-5,[-0.5 2.5],'LineWidth',2,'Color','k')
plot([-3 -3]-5,[-3.5 -1],'LineWidth',2,'Color','k')
plot([-4 -2]-5,[-0.5 -0.5],'LineWidth',2,'Color','k')
plot([-3.5 -2.5]-5,[-1 -1],'LineWidth',2,'Color','k')
plot([-3 -3]-5,[-0.5 2.5]-6,'LineWidth',2,'Color','k')
plot([-3 -3]-5,[-3.5 -1]-6,'LineWidth',2,'Color','k')
plot([-4 -2]-5,[-0.5 -0.5]-6,'LineWidth',2,'Color','k')
plot([-3.5 -2.5]-5,[-1 -1]-6,'LineWidth',2,'Color','k')
plot([-3 -1.5]-5,[-3.5 -3.5],'LineWidth',2,'Color','k')
plot([-1.5 -1.5]-5,[-3.5 -4],'LineWidth',2,'Color','k')
plot([-2.5 -0.5]-5,[-4 -4],'LineWidth',2,'Color','k')
plot([-2 -1]-5,[-4.3 -4.3],'LineWidth',2,'Color','k')
plot([-1.75 -1.25]-5,[-4.6 -4.6],'LineWidth',2,'Color','k')

% switches 

hd1 = plot([1 1.5],[-0.5 0.8],'LineWidth',9,'Color','k');
hd2 = plot([1 1.5],[-0.5 0.8]-7.5,'LineWidth',9,'Color','k');
hd3 = plot([1 1.5]+4,[-0.5 0.8],'LineWidth',9,'Color','k');
hd4 = plot([1 1.5]+4,[-0.5 0.8]-7.5,'LineWidth',9,'Color','k');
hd5 = plot([1 1.5]+8,[-0.5 0.8],'LineWidth',9,'Color','k');
hd6 = plot([1 1.5]+8,[-0.5 0.8]-7.5,'LineWidth',9,'Color','k');

ht1 = text(0.1,0.15,'1','FontSize',14,'HorizontalAlignment','center','FontWeight','bold');
ht2 = text(0.1,0.15-7.5,'2','FontSize',14,'HorizontalAlignment','center','FontWeight','bold');
ht3 = text(0.1+4,0.15,'3','FontSize',14,'HorizontalAlignment','center','FontWeight','bold');
ht4 = text(0.1+4,0.15-7.5,'4','FontSize',14,'HorizontalAlignment','center','FontWeight','bold');
ht5 = text(0.1+8,0.15,'5','FontSize',14,'HorizontalAlignment','center','FontWeight','bold');
ht6 = text(0.1+8,0.15-7.5,'6','FontSize',14,'HorizontalAlignment','center','FontWeight','bold');

% arms

haau = plot([1 1],[-2 -0.5],'LineWidth',2,'Color','k'); % arm a upper
haal = plot([1 1],[-6.5 -2],'LineWidth',2,'Color','k'); % arm a lower
habu = plot([5 5],[-3.5 -0.5],'LineWidth',2,'Color','k'); % arm b upper
habl = plot([5 5],[-6.5 -3.5],'LineWidth',2,'Color','k'); % arm b lower
hacu = plot([9 9],[-5 -0.5],'LineWidth',2,'Color','k'); % arm c upper
hacl = plot([9 9],[-6.5 -5],'LineWidth',2,'Color','k'); % arm c lower

% dc link

hd1u = plot([1 1],[1 2.5],'LineWidth',2,'Color','k'); % diode 1 upper
hd3u = plot([5 5],[1 2.5],'LineWidth',2,'Color','k'); % diode 3 upper
hd5u = plot([9 9],[1 2.5],'LineWidth',2,'Color','k'); % diode 5 upper
hd2l = plot([1 1],[-8 -9.5],'LineWidth',2,'Color','k'); % diode 2 lower
hd4l = plot([5 5],[-8 -9.5],'LineWidth',2,'Color','k'); % diode 4 lower
hd6l = plot([9 9],[-8 -9.5],'LineWidth',2,'Color','k'); % diode 5 lower

hudc1 = plot([1 5],[2.5 2.5],'LineWidth',2,'Color','k'); % dc upper 1
hudc2 = plot([5 9],[2.5 2.5],'LineWidth',2,'Color','k'); % dc upper 2
hudc3 = plot([-8 1],[2.5 2.5],'LineWidth',2,'Color','k'); % dc upper 3
hldc1 = plot([1 5],[-9.5 -9.5],'LineWidth',2,'Color','k'); % dc lower 1
hldc2 = plot([5 9],[-9.5 -9.5],'LineWidth',2,'Color','k'); % dc lower 2
hldc3 = plot([-8 1],[-9.5 -9.5],'LineWidth',2,'Color','k'); % dc lower 3

% ac supply

hcs1 = plot([9 11],[-2 -2]-3,'LineWidth',2,'Color','b'); % phase C supply

th = linspace(0,pi, 100);
R = 0.3; 

hbs1 = plot([-3 0.7]+8,[-3.5 -3.5],'LineWidth',2,'Color','g'); % phase B supply
hbs2 = plot([1.3 3]+8,[-3.5 -3.5],'LineWidth',2,'Color','g'); % phase B supply

% x1 = R*cos(th) + 1+8;
% y1 = R*sin(th) - 3.5;
% hbs3 = plot(x1,y1,'LineWidth',2,'Color','g');

has1 = plot([-3 0.7]+4,[-5 -5]+3,'LineWidth',2,'Color','r'); % phase C supply
has2 = plot([1.3 4.7]+4,[-5 -5]+3,'LineWidth',2,'Color','r'); % phase C supply
has3 = plot([5.3 7]+4,[-5 -5]+3,'LineWidth',2,'Color','r'); % phase C supply

% x2 = R*cos(th) + 1+4;
% y2 = R*sin(th) - 5+3;
% has4 = plot(x2,y2,'LineWidth',2,'Color','r');

plot(0,-18,'')
plot(0,10,'')

% x3 = R*cos(th) + 5+4;
% y3 = R*sin(th) - 5+3;
% has5 = plot(x3,y3,'LineWidth',2,'Color','r');

text(10.2,-1.2,'A','FontSize',14)
text(10.2,-2.7,'B','FontSize',14)
text(10.2,-4.2,'C','FontSize',14)

%axis([-10 60 -30 5],'equal')
%axis([-10 60 -30 5],'equal')
axis('equal')

%% Lower Drive

y_drive = -15;

% switches 

lhd1 = plot([1 1.5],[-0.5 0.8]+y_drive,'LineWidth',9,'Color','k');
lhd2 = plot([1 1.5],[-0.5 0.8]-7.5+y_drive,'LineWidth',9,'Color','k');
lhd3 = plot([1 1.5]+4,[-0.5 0.8]+y_drive,'LineWidth',9,'Color','k');
lhd4 = plot([1 1.5]+4,[-0.5 0.8]-7.5+y_drive,'LineWidth',9,'Color','k');
lhd5 = plot([1 1.5]+8,[-0.5 0.8]+y_drive,'LineWidth',9,'Color','k');
lhd6 = plot([1 1.5]+8,[-0.5 0.8]-7.5+y_drive,'LineWidth',9,'Color','k');

lht1 = text(0.1,0.15+y_drive,'7','FontSize',14,'HorizontalAlignment','center','FontWeight','bold');
lht2 = text(0.1,0.15-7.5+y_drive,'8','FontSize',14,'HorizontalAlignment','center','FontWeight','bold');
lht3 = text(0.1+4,0.15+y_drive,'9','FontSize',14,'HorizontalAlignment','center','FontWeight','bold');
lht4 = text(0.1+4,0.15-7.5+y_drive,'10','FontSize',14,'HorizontalAlignment','center','FontWeight','bold');
lht5 = text(0.1+8,0.15+y_drive,'11','FontSize',14,'HorizontalAlignment','center','FontWeight','bold');
lht6 = text(0.1+8,0.15-7.5+y_drive,'12','FontSize',14,'HorizontalAlignment','center','FontWeight','bold');

% arms

lhaau = plot([1 1],[-2 -0.5]+y_drive,'LineWidth',2,'Color','k'); % arm a upper
lhaal = plot([1 1],[-6.5 -2]+y_drive,'LineWidth',2,'Color','k'); % arm a lower
lhabu = plot([5 5],[-3.5 -0.5]+y_drive,'LineWidth',2,'Color','k'); % arm b upper
lhabl = plot([5 5],[-6.5 -3.5]+y_drive,'LineWidth',2,'Color','k'); % arm b lower
lhacu = plot([9 9],[-5 -0.5]+y_drive,'LineWidth',2,'Color','k'); % arm c upper
lhacl = plot([9 9],[-6.5 -5]+y_drive,'LineWidth',2,'Color','k'); % arm c lower

% dc link

lhd1u = plot([1 1],[1 2.5]+y_drive,'LineWidth',2,'Color','k'); % diode 1 upper
lhd3u = plot([5 5],[1 2.5]+y_drive,'LineWidth',2,'Color','k'); % diode 3 upper
lhd5u = plot([9 9],[1 2.5]+y_drive,'LineWidth',2,'Color','k'); % diode 5 upper
lhd2l = plot([1 1],[-8 -9.5]+y_drive,'LineWidth',2,'Color','k'); % diode 2 lower
lhd4l = plot([5 5],[-8 -9.5]+y_drive,'LineWidth',2,'Color','k'); % diode 4 lower
lhd6l = plot([9 9],[-8 -9.5]+y_drive,'LineWidth',2,'Color','k'); % diode 5 lower

lhudc1 = plot([1 5],[2.5 2.5]+y_drive,'LineWidth',2,'Color','k'); % dc upper 1
lhudc2 = plot([5 9],[2.5 2.5]+y_drive,'LineWidth',2,'Color','k'); % dc upper 2
lhudc3 = plot([-3 1],[2.5 2.5]+y_drive,'LineWidth',2,'Color','k'); % dc upper 3
lhldc1 = plot([1 5],[-9.5 -9.5]+y_drive,'LineWidth',2,'Color','k'); % dc lower 1
lhldc2 = plot([5 9],[-9.5 -9.5]+y_drive,'LineWidth',2,'Color','k'); % dc lower 2
lhldc3 = plot([-5 1],[-9.5 -9.5]+y_drive,'LineWidth',2,'Color','k'); % dc lower 3
lhldc4 = plot([-5 -5],[-9.5 5.5]+y_drive,'LineWidth',2,'Color','k'); % dc lower 3
lhldc5 = plot([-3 -3],[2.5 5.2]+y_drive,'LineWidth',2,'Color','k'); % dc lower 3
lhldc6 = plot([-3 -3],[5.8 17.5]+y_drive,'LineWidth',2,'Color','k'); % dc lower 3

% ac supply

lhcs1 = plot([9 11],[-2 -2]-3+y_drive,'LineWidth',2,'Color',bb); % phase C supply

th = linspace(0,pi, 100);
R = 0.3; 

lhbs1 = plot([-3 0.7]+8,[-3.5 -3.5]+y_drive,'LineWidth',2,'Color',gg); % phase B supply
lhbs2 = plot([1.3 3]+8,[-3.5 -3.5]+y_drive,'LineWidth',2,'Color',gg); % phase B supply

% x1 = R*cos(th) + 1+8;
% y1 = R*sin(th) - 3.5;
% lhbs3 = plot(x1,y1+y_drive,'LineWidth',2,'Color',gg);

lhas1 = plot([-3 0.7]+4,[-5 -5]+3+y_drive,'LineWidth',2,'Color',rr); % phase C supply
lhas2 = plot([1.3 4.7]+4,[-5 -5]+3+y_drive,'LineWidth',2,'Color',rr); % phase C supply
lhas3 = plot([5.3 7]+4,[-5 -5]+3+y_drive,'LineWidth',2,'Color',rr); % phase C supply
% 
% x2 = R*cos(th) + 1+4;
% y2 = R*sin(th) - 5+3;
% lhas4 = plot(x2,y2+y_drive,'LineWidth',2,'Color',rr);

plot(0,-18,'')
plot(0,10,'')
% 
% x3 = R*cos(th) + 5+4;
% y3 = R*sin(th) - 5+3;
% lhas5 = plot(x3,y3+y_drive,'LineWidth',2,'Color',rr);

text(10.2,-1.2+y_drive,'X','FontSize',14)
text(10.2,-2.7+y_drive,'Y','FontSize',14)
text(10.2,-4.2+y_drive,'Z','FontSize',14)


%% Motor

x_motor = 23;
y_motor = -11;

motor_scale = 6;

text(0+x_motor,1.45*motor_scale+y_motor,'A','FontSize',14,'HorizontalAlignment','center')
text(-1.45*sin(2*pi/3)*motor_scale+x_motor,1.45*cos(2*pi/3)*motor_scale+y_motor,'B','FontSize',14,'HorizontalAlignment','center')
text(-1.45*sin(-2*pi/3)*motor_scale+x_motor,1.45*cos(-2*pi/3)*motor_scale+y_motor,'C','FontSize',14,'HorizontalAlignment','center')

text(-1.45*sin(pi/6)*motor_scale+x_motor,1.45*cos(pi/6)*motor_scale+y_motor,'X','FontSize',14,'HorizontalAlignment','center')
text(-1.45*sin(pi/6+2*pi/3)*motor_scale+x_motor,1.45*cos(pi/6+2*pi/3)*motor_scale+y_motor,'Y','FontSize',14,'HorizontalAlignment','center')
text(-1.45*sin(pi/6-2*pi/3)*motor_scale+x_motor,1.45*cos(pi/6-2*pi/3)*motor_scale+y_motor,'Z','FontSize',14,'HorizontalAlignment','center')



% outer stator circle

rO = 1.3;

thC = linspace(0,2*pi,100);

hOSC = plot(rO*cos(thC)*motor_scale+x_motor,rO*sin(thC)*motor_scale+y_motor,'k');

%axis([-1.5 2.5 -1.5 1.5],'equal')

% inner stator circle

thCR = linspace(-pi/2+pi,pi/2-pi,50);
thCR1 = linspace(pi/2+pi,pi/2-pi,50);

rIC = 1.2;
dR = 0.45;

hISB = plot((rIC-dR)*cos(thCR1+pi)*motor_scale+x_motor,(rIC-dR)*sin(thCR1+pi)*motor_scale+y_motor,'k'); % bottom
hIST = plot((rIC-dR)*cos(thCR1)*motor_scale+x_motor,(rIC-dR)*sin(thCR1)*motor_scale+y_motor,'k'); % top


% wires

rWC = [0.021 0.025 0.032 0.05 0.075 0.1 0.075 0.05 0.032 0.025 0.021]*2;

rW = 1+rWC;

wa = ([6 18 30 45 65 90 115 135 150 162 174])*pi/180;

rD = [0.005 0.01 0.015 0.02 0.03 0.06 0.03 0.02 0.015 0.01 0.005];

for lw = 6%1:numel(rWC)
    
    
    ooT = rW(lw)-dR/2+0.01;
    ooB = rW(lw)-dR/2-0.01;
    
    hTC = plot((rWC(lw)*cos(thC)+ooT*cos(90*pi/180))*motor_scale+x_motor,(rWC(lw)*sin(thC)+ooT*sin(90*pi/180))*motor_scale+y_motor,'k');
    hBC = plot((rWC(lw)*cos(thC+pi/6)-ooT*cos(90*pi/180-pi/6))*motor_scale+x_motor,(-rWC(lw)*sin(thC+pi/6)-ooT*sin(90*pi/180-pi/6))*motor_scale+y_motor,'k');
    hTCb = plot((rWC(lw)*cos(thC)+ooT*cos(210*pi/180))*motor_scale+x_motor,(rWC(lw)*sin(thC)+ooT*sin(210*pi/180))*motor_scale+y_motor,'k');
    hBCb = plot((rWC(lw)*cos(thC+pi/6)-ooT*cos(210*pi/180-pi/6))*motor_scale+x_motor,(-rWC(lw)*sin(thC+pi/6)-ooT*sin(210*pi/180-pi/6))*motor_scale+y_motor,'k');
    hTCc = plot((rWC(lw)*cos(thC)+ooT*cos(330*pi/180))*motor_scale+x_motor,(rWC(lw)*sin(thC)+ooT*sin(330*pi/180))*motor_scale+y_motor,'k');
    hBCc = plot((rWC(lw)*cos(thC+pi/6)-ooT*cos(330*pi/180-pi/6))*motor_scale+x_motor,(-rWC(lw)*sin(thC+pi/6)-ooT*sin(330*pi/180-pi/6))*motor_scale+y_motor,'k');
    

    % abc

    hDa = patch((rD(lw)*cos(thC)+ooT*cos(90*pi/180))*motor_scale+x_motor,(rD(lw)*sin(thC)+ooT*sin(90*pi/180))*motor_scale+y_motor,'r');%set(hDa,'FaceColor',[255 165 0]/255);
    hDb = patch((rD(lw)*cos(thC)+ooT*cos(210*pi/180))*motor_scale+x_motor,(rD(lw)*sin(thC)+ooT*sin(210*pi/180))*motor_scale+y_motor,'g');%set(hDb,'FaceColor',[0 158 115]/255);
    hDc = patch((rD(lw)*cos(thC)+ooT*cos(330*pi/180))*motor_scale+x_motor,(rD(lw)*sin(thC)+ooT*sin(330*pi/180))*motor_scale+y_motor,'b');%set(hDc,'FaceColor',[97 100 252]/255);

    % xyz

    hDx = patch((rD(lw)*cos(thC+pi/6)+ooT*cos(90*pi/180+pi/6))*motor_scale+x_motor,(rD(lw)*sin(thC+pi/6)+ooT*sin(90*pi/180+pi/6))*motor_scale+y_motor,'r');set(hDx,'FaceColor',[255 165 0]/255);
    hDy = patch((rD(lw)*cos(thC+pi/6)+ooT*cos(210*pi/180+pi/6))*motor_scale+x_motor,(rD(lw)*sin(thC+pi/6)+ooT*sin(210*pi/180+pi/6))*motor_scale+y_motor,'g');set(hDy,'FaceColor',[0 158 115]/255);
    hDz = patch((rD(lw)*cos(thC+pi/6)+ooT*cos(330*pi/180+pi/6))*motor_scale+x_motor,(rD(lw)*sin(thC+pi/6)+ooT*sin(330*pi/180+pi/6))*motor_scale+y_motor,'b');set(hDz,'FaceColor',[97 100 252]/255);
   
end



% inner rotor circle

rIRC = 0.5;


% magnets

beta = 40; % magnet angle in degrees
thM = linspace(0,beta*pi/180,50)-beta*pi/180/2;

rIM = rIRC-0.5; % inner radius
rOM = rIM+0.23+0.5; % outer radius

% north

hMN = patch([0 rOM*cos(fliplr(thM)) 0]*motor_scale+x_motor,[-rOM*sin((thM(1))) rOM*sin(fliplr(thM)) rOM*sin((thM(1)))]*motor_scale+y_motor,[255 128 0]/255);

% south

hMS = patch(-[0 rOM*cos(-fliplr(thM)) 0]*motor_scale+x_motor,-[-rOM*sin(fliplr(thM(1))) rOM*sin(fliplr(thM)) rOM*sin(fliplr(thM(1)))]*motor_scale+y_motor,[97 189 252]/255);

% flux lines

theta = linspace(0,2*pi,100);

theta1 = linspace(-0.8*pi/2,0.8*pi/2,50)-pi/2;
theta2 = linspace(-0.55*pi/2,0.55*pi/2,50)-pi/2;


% line between wires

hWL = plot([0 0]*motor_scale+x_motor,[0 rO]*motor_scale+y_motor,'k:');
hWLB = plot([0 rO*sin(-2*pi/3)]*motor_scale+x_motor,[0 rO*cos(-2*pi/3)]*motor_scale+y_motor,'k:');
hWLC = plot([0 rO*sin(2*pi/3)]*motor_scale+x_motor,[0 rO*cos(2*pi/3)]*motor_scale+y_motor,'k:');

hWLx = plot([0 rO*sin(-pi/6)]*motor_scale+x_motor,[0 rO*cos(-pi/6)]*motor_scale+y_motor,'k:');
hWLBy = plot([0 rO*sin(-2*pi/3-pi/6)]*motor_scale+x_motor,[0 rO*cos(-2*pi/3-pi/6)]*motor_scale+y_motor,'k:');
hWLCz = plot([0 rO*sin(2*pi/3-pi/6)]*motor_scale+x_motor,[0 rO*cos(2*pi/3-pi/6)]*motor_scale+y_motor,'k:');

 
% rotate magnets

pause(2)

%thRotation = linspace(0,4*pi,2000); % rotation angle

[thetaN1,rhoN1] = cart2pol(0.7*cos(theta)*motor_scale,(0.5*sin(theta)+0.5)*motor_scale);
[thetaN2,rhoN2] = cart2pol(0.6*cos(theta)*motor_scale,(0.45*sin(theta)+0.45)*motor_scale);
[thetaN3,rhoN3] = cart2pol(0.8*cos(theta)*motor_scale,(0.55*sin(theta)+0.55)*motor_scale);
[thetaN4,rhoN4] = cart2pol(1*cos(theta1)*motor_scale,(0.65*sin(theta1)+0.65)*motor_scale);
[thetaN5,rhoN5] = cart2pol(1.4*cos(theta2)*motor_scale,(0.8*sin(theta2)+0.8)*motor_scale);

[thetaS1,rhoS1] = cart2pol(0.7*cos(theta)*motor_scale,(0.5*sin(theta)-0.5)*motor_scale);
[thetaS2,rhoS2] = cart2pol(0.6*cos(theta)*motor_scale,(0.45*sin(theta)-0.45)*motor_scale);
[thetaS3,rhoS3] = cart2pol(0.8*cos(theta)*motor_scale,(0.55*sin(theta)-0.55)*motor_scale);
[thetaS4,rhoS4] = cart2pol(-1*cos(theta1)*motor_scale,(-0.65*sin(theta1)-0.65)*motor_scale);
[thetaS5,rhoS5] = cart2pol(-1.4*cos(theta2)*motor_scale,(-0.8*sin(theta2)-0.8)*motor_scale);

%% Dynamic Visualization

thRotation = theta_deg.Data(1:dt1:end)*pi/180-3.5*pi/180 - pi/2;

sw_data = switch_upper.Data(1:dt1:end,:);
sw_data2 = switch_lower.Data(1:dt1:end,:);

Iabc1 = Iabc1(1:dt:end,:);
Ixyz1 = Ixyz1(1:dt:end,:);
w1 = w1(1:dt:end,:);

thRotation = thRotation(1:dt:end);
sw_data = sw_data(1:dt:end,:);
sw_data2 = sw_data2(1:dt:end,:);


for l = 1:numel(thRotation)

set(hw,'YData',w1((1:no_steps)+l))
set(hiabc(1),'YData',Iabc1((1:no_steps)+l,1)-18)
set(hiabc(2),'YData',Iabc1((1:no_steps)+l,2)-18)
set(hiabc(3),'YData',Iabc1((1:no_steps)+l,3)-18)
set(hixyz(1),'YData',Ixyz1((1:no_steps)+l,1)-18)
set(hixyz(2),'YData',Ixyz1((1:no_steps)+l,2)-18)
set(hixyz(3),'YData',Ixyz1((1:no_steps)+l,3)-18)



%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% coil color

 if sum(sw_data(l,:) == [0 0 0 0 0 0])==6

    set(hDa,'FaceColor','w')
    set(hDb,'FaceColor','w')
    set(hDc,'FaceColor','w')
        
        set(hd1,'XData',[1 1.5],'YData',[-0.5 0.8])
        set(hd2,'XData',[1 1.5],'YData',[-0.5 0.8]-7.5)
        set(hd3,'XData',[1 1.5]+4,'YData',[-0.5 0.8])
        set(hd4,'XData',[1 1.5]+4,'YData',[-0.5 0.8]-7.5)
        set(hd5,'XData',[1 1.5]+8,'YData',[-0.5 0.8])
        set(hd6,'XData',[1 1.5]+8,'YData',[-0.5 0.8]-7.5)
        
        set(hd1,'Color','k')
        set(hd2,'Color','k')
        set(hd3,'Color','k')
        set(hd4,'Color','k')
        set(hd5,'Color','k')
        set(hd6,'Color','k')
        set(ht1,'Color','k')
        set(ht2,'Color','k')
        set(ht3,'Color','k')
        set(ht4,'Color','k')
        set(ht5,'Color','k')
        set(ht6,'Color','k')

    set(hd1u,'Color','k')
    set(hd3u,'Color','k')
    set(hd5u,'Color','k')
    
       
    set(hd2l,'Color','k')
    set(hd4l,'Color','k')
    set(hd6l,'Color','k')
    
    set(haau,'Color','k')
    set(haal,'Color','k')
    set(habu,'Color','k')
    set(habl,'Color','k')
    set(hacu,'Color','k')
    set(hacl,'Color','k')
    
    set(has1,'Color','k')
    set(has2,'Color','k')
    set(has3,'Color','k')

    set(hbs1,'Color','k')
    set(hbs2,'Color','k')

    set(hcs1,'Color','k')


elseif sum(sw_data(l,:) == [1 0 0 0 0 1])==6

    set(hDa,'FaceColor','r')
    set(hDb,'FaceColor','w')
    set(hDc,'FaceColor','b')
             
        set(hd1,'XData',[1 1],'YData',[-0.5 1])
        set(hd2,'XData',[1 1.5],'YData',[-0.5 0.8]-7.5)
        set(hd3,'XData',[1 1.5]+4,'YData',[-0.5 0.8])
        set(hd4,'XData',[1 1.5]+4,'YData',[-0.5 0.8]-7.5)
        set(hd5,'XData',[1 1.5]+8,'YData',[-0.5 0.8])
        set(hd6,'XData',[1 1]+8,'YData',[-0.5 1]-7.5)
        
        set(hd1,'Color','r')
        set(hd2,'Color','k')
        set(hd3,'Color','k')
        set(hd4,'Color','k')
        set(hd5,'Color','k')
        set(hd6,'Color','b')
        set(ht1,'Color','r')
        set(ht2,'Color','k')
        set(ht3,'Color','k')
        set(ht4,'Color','k')
        set(ht5,'Color','k')
        set(ht6,'Color','b')

    set(hd1u,'Color','r')
    set(hd3u,'Color','k')
    set(hd5u,'Color','k')
    
    set(hd2l,'Color','k')
    set(hd4l,'Color','k')
    set(hd6l,'Color','b')
    
    set(haau,'Color','r')
    set(haal,'Color','k')
    set(habu,'Color','k')
    set(habl,'Color','k')
    set(hacu,'Color','k')
    set(hacl,'Color','b')
    
    set(has1,'Color','r')
    set(has2,'Color','r')
    set(has3,'Color','r')
    
    set(hbs1,'Color','k')
    set(hbs2,'Color','k')

    set(hcs1,'Color','b')


elseif sum(sw_data(l,:) == [0 0 1 0 0 1])==6

    set(hDa,'FaceColor','w')
    set(hDb,'FaceColor','r')
    set(hDc,'FaceColor','b')
            set(hd1,'XData',[1 1.5],'YData',[-0.5 0.8])
        set(hd2,'XData',[1 1.5],'YData',[-0.5 0.8]-7.5)
        set(hd3,'XData',[1 1]+4,'YData',[-0.5 1])
        set(hd4,'XData',[1 1.5]+4,'YData',[-0.5 0.8]-7.5)
        set(hd5,'XData',[1 1.5]+8,'YData',[-0.5 0.8])
        set(hd6,'XData',[1 1]+8,'YData',[-0.5 1]-7.5)
        
        set(hd1,'Color','k')
        set(hd2,'Color','k')
        set(hd3,'Color','r')
        set(hd4,'Color','k')
        set(hd5,'Color','k')
        set(hd6,'Color','b')
        set(ht1,'Color','k')
        set(ht2,'Color','k')
        set(ht3,'Color','r')
        set(ht4,'Color','k')
        set(ht5,'Color','k')
        set(ht6,'Color','b')

    set(hd1u,'Color','k')
    set(hd3u,'Color','r')
    set(hd5u,'Color','k')
    
    set(hd2l,'Color','k')
    set(hd4l,'Color','k')
    set(hd6l,'Color','b')
    
    set(haau,'Color','k')
    set(haal,'Color','k')
    set(habu,'Color','r')
    set(habl,'Color','k')
    set(hacu,'Color','k')
    set(hacl,'Color','b')
    
    set(has1,'Color','k')
    set(has2,'Color','k')
    set(has3,'Color','k')
    
    set(hbs1,'Color','r')
    set(hbs2,'Color','r')

    set(hcs1,'Color','b')


elseif sum(sw_data(l,:) == [0 1 1 0 0 0])==6

    set(hDa,'FaceColor','b')
    set(hDb,'FaceColor','r')
    set(hDc,'FaceColor','w')
            set(hd1,'XData',[1 1.5],'YData',[-0.5 0.8])
        set(hd2,'XData',[1 1],'YData',[-0.5 1]-7.5)
        set(hd3,'XData',[1 1]+4,'YData',[-0.5 1])
        set(hd4,'XData',[1 1.5]+4,'YData',[-0.5 0.8]-7.5)
        set(hd5,'XData',[1 1.5]+8,'YData',[-0.5 0.8])
        set(hd6,'XData',[1 1.5]+8,'YData',[-0.5 0.8]-7.5)
        
        set(hd1,'Color','k')
        set(hd2,'Color','b')
        set(hd3,'Color','r')
        set(hd4,'Color','k')
        set(hd5,'Color','k')
        set(hd6,'Color','k')
        set(ht1,'Color','k')
        set(ht2,'Color','b')
        set(ht3,'Color','r')
        set(ht4,'Color','k')
        set(ht5,'Color','k')
        set(ht6,'Color','k')

    set(hd1u,'Color','k')
    set(hd3u,'Color','r')
    set(hd5u,'Color','k')
    
    set(hd2l,'Color','b')
    set(hd4l,'Color','k')
    set(hd6l,'Color','k')
    
    set(haau,'Color','k')
    set(haal,'Color','b')
    set(habu,'Color','r')
    set(habl,'Color','k')
    set(hacu,'Color','k')
    set(hacl,'Color','k')
    
    set(has1,'Color','b')
    set(has2,'Color','b')
    set(has3,'Color','b')
    
    set(hbs1,'Color','r')
    set(hbs2,'Color','r')

    set(hcs1,'Color','k')

elseif sum(sw_data(l,:) == [0 1 0 0 1 0])==6

    set(hDa,'FaceColor','b')
    set(hDb,'FaceColor','w')
    set(hDc,'FaceColor','r')
            set(hd1,'XData',[1 1.5],'YData',[-0.5 0.8])
        set(hd2,'XData',[1 1],'YData',[-0.5 1]-7.5)
        set(hd3,'XData',[1 1.5]+4,'YData',[-0.5 0.8])
        set(hd4,'XData',[1 1.5]+4,'YData',[-0.5 0.8]-7.5)
        set(hd5,'XData',[1 1]+8,'YData',[-0.5 1])
        set(hd6,'XData',[1 1.5]+8,'YData',[-0.5 0.8]-7.5)
        
        set(hd1,'Color','k')
        set(hd2,'Color','b')
        set(hd3,'Color','k')
        set(hd4,'Color','k')
        set(hd5,'Color','r')
        set(hd6,'Color','k')
        set(ht1,'Color','k')
        set(ht2,'Color','b')
        set(ht3,'Color','k')
        set(ht4,'Color','k')
        set(ht5,'Color','r')
        set(ht6,'Color','k')

    set(hd1u,'Color','k')
    set(hd3u,'Color','k')
    set(hd5u,'Color','r')
       
    set(hd2l,'Color','b')
    set(hd4l,'Color','k')
    set(hd6l,'Color','k')
    
    set(haau,'Color','k')
    set(haal,'Color','b')
    set(habu,'Color','k')
    set(habl,'Color','k')
    set(hacu,'Color','r')
    set(hacl,'Color','k')
    
    set(has1,'Color','b')
    set(has2,'Color','b')
    set(has3,'Color','b')
    
    set(hbs1,'Color','k')
    set(hbs2,'Color','k')

    set(hcs1,'Color','r')

elseif sum(sw_data(l,:) == [0 0 0 1 1 0])==6

    set(hDa,'FaceColor','w')
    set(hDb,'FaceColor','b')
    set(hDc,'FaceColor','r')
            set(hd1,'XData',[1 1.5],'YData',[-0.5 0.8])
        set(hd2,'XData',[1 1.5],'YData',[-0.5 0.8]-7.5)
        set(hd3,'XData',[1 1.5]+4,'YData',[-0.5 0.8])
        set(hd4,'XData',[1 1]+4,'YData',[-0.5 1]-7.5)
        set(hd5,'XData',[1 1]+8,'YData',[-0.5 1])
        set(hd6,'XData',[1 1.5]+8,'YData',[-0.5 0.8]-7.5)
        
        set(hd1,'Color','k')
        set(hd2,'Color','k')
        set(hd3,'Color','k')
        set(hd4,'Color','b')
        set(hd5,'Color','r')
        set(hd6,'Color','k')
        set(ht1,'Color','k')
        set(ht2,'Color','k')
        set(ht3,'Color','k')
        set(ht4,'Color','b')
        set(ht5,'Color','r')
        set(ht6,'Color','k')

    set(hd1u,'Color','k')
    set(hd3u,'Color','k')
    set(hd5u,'Color','r')
       
    set(hd2l,'Color','k')
    set(hd4l,'Color','b')
    set(hd6l,'Color','k')
    
    set(haau,'Color','k')
    set(haal,'Color','k')
    set(habu,'Color','k')
    set(habl,'Color','b')
    set(hacu,'Color','r')
    set(hacl,'Color','k')
    
    set(has1,'Color','k')
    set(has2,'Color','k')
    set(has3,'Color','k')
    
    set(hbs1,'Color','b')
    set(hbs2,'Color','b')

    set(hcs1,'Color','r')

elseif sum(sw_data(l,:) == [1 0 0 1 0 0])==6

    set(hDa,'FaceColor','r')
    set(hDb,'FaceColor','b')
    set(hDc,'FaceColor','w')
            set(hd1,'XData',[1 1],'YData',[-0.5 1])
        set(hd2,'XData',[1 1.5],'YData',[-0.5 0.8]-7.5)
        set(hd3,'XData',[1 1.5]+4,'YData',[-0.5 0.8])
        set(hd4,'XData',[1 1]+4,'YData',[-0.5 1]-7.5)
        set(hd5,'XData',[1 1.5]+8,'YData',[-0.5 0.8])
        set(hd6,'XData',[1 1.5]+8,'YData',[-0.5 0.8]-7.5)
        
        set(hd1,'Color','r')
        set(hd2,'Color','k')
        set(hd3,'Color','k')
        set(hd4,'Color','b')
        set(hd5,'Color','k')
        set(hd6,'Color','k')
        set(ht1,'Color','r')
        set(ht2,'Color','k')
        set(ht3,'Color','k')
        set(ht4,'Color','b')
        set(ht5,'Color','k')
        set(ht6,'Color','k')

    set(hd1u,'Color','r')
    set(hd3u,'Color','k')
    set(hd5u,'Color','k')
       
    set(hd2l,'Color','k')
    set(hd4l,'Color','b')
    set(hd6l,'Color','k')
    
    set(haau,'Color','r')
    set(haal,'Color','k')
    set(habu,'Color','k')
    set(habl,'Color','b')
    set(hacu,'Color','k')
    set(hacl,'Color','k')
    
    set(has1,'Color','r')
    set(has2,'Color','r')
    set(has3,'Color','r')
    
    set(hbs1,'Color','b')
    set(hbs2,'Color','b')

    set(hcs1,'Color','k')

else
    set(hDa,'FaceColor','w')
    set(hDb,'FaceColor','w')
    set(hDc,'FaceColor','w')
            set(hd1,'XData',[1 1.5],'YData',[-0.5 0.8])
        set(hd2,'XData',[1 1.5],'YData',[-0.5 0.8]-7.5)
        set(hd3,'XData',[1 1.5]+4,'YData',[-0.5 0.8])
        set(hd4,'XData',[1 1.5]+4,'YData',[-0.5 0.8]-7.5)
        set(hd5,'XData',[1 1.5]+8,'YData',[-0.5 0.8])
        set(hd6,'XData',[1 1.5]+8,'YData',[-0.5 0.8]-7.5)
        
        set(hd1,'Color','k')
        set(hd2,'Color','k')
        set(hd3,'Color','k')
        set(hd4,'Color','k')
        set(hd5,'Color','k')
        set(hd6,'Color','k')
        set(ht1,'Color','k')
        set(ht2,'Color','k')
        set(ht3,'Color','k')
        set(ht4,'Color','k')
        set(ht5,'Color','k')
        set(ht6,'Color','k')

    set(hd1u,'Color','k')
    set(hd3u,'Color','k')
    set(hd5u,'Color','k')
    
    set(hd2l,'Color','k')
    set(hd4l,'Color','k')
    set(hd6l,'Color','k')
    
    set(haau,'Color','k')
    set(haal,'Color','k')
    set(habu,'Color','k')
    set(habl,'Color','k')
    set(hacu,'Color','k')
    set(hacl,'Color','k')
    
    set(has1,'Color','k')
    set(has2,'Color','k')
    set(has3,'Color','k')
    
    set(hbs1,'Color','k')
    set(hbs2,'Color','k')

    set(hcs1,'Color','k')

 end


 if sum(sw_data2(l,:) == [0 0 0 0 0 0])==6

    set(hDx,'FaceColor','w')
    set(hDy,'FaceColor','w')
    set(hDz,'FaceColor','w')
             
        set(lhd1,'XData',[1 1.5],'YData',[-0.5 0.8]+y_drive)
        set(lhd2,'XData',[1 1.5],'YData',[-0.5 0.8]-7.5+y_drive)
        set(lhd3,'XData',[1 1.5]+4,'YData',[-0.5 0.8]+y_drive)
        set(lhd4,'XData',[1 1.5]+4,'YData',[-0.5 0.8]-7.5+y_drive)
        set(lhd5,'XData',[1 1.5]+8,'YData',[-0.5 0.8]+y_drive)
        set(lhd6,'XData',[1 1.5]+8,'YData',[-0.5 0.8]-7.5+y_drive)
        
        set(lhd1,'Color','k')
        set(lhd2,'Color','k')
        set(lhd3,'Color','k')
        set(lhd4,'Color','k')
        set(lhd5,'Color','k')
        set(lhd6,'Color','k')
        set(lht1,'Color','k')
        set(lht2,'Color','k')
        set(lht3,'Color','k')
        set(lht4,'Color','k')
        set(lht5,'Color','k')
        set(lht6,'Color','k')

    set(lhd1u,'Color','k')
    set(lhd3u,'Color','k')
    set(lhd5u,'Color','k')
    
    set(lhd2l,'Color','k')
    set(lhd4l,'Color','k')
    set(lhd6l,'Color','k')
    
    set(lhaau,'Color','k')
    set(lhaal,'Color','k')
    set(lhabu,'Color','k')
    set(lhabl,'Color','k')
    set(lhacu,'Color','k')
    set(lhacl,'Color','k')

    set(lhas1,'Color','k')
    set(lhas2,'Color','k')
    set(lhas3,'Color','k')

    set(lhbs1,'Color','k')
    set(lhbs2,'Color','k')

    set(lhcs1,'Color','k')



elseif sum(sw_data2(l,:) == [1 0 0 0 0 1])==6

    set(hDx,'FaceColor',rr)
    set(hDy,'FaceColor','w')
    set(hDz,'FaceColor',bb)
         
        set(lhd1,'XData',[1 1],'YData',[-0.5 1]+y_drive)
        set(lhd2,'XData',[1 1.5],'YData',[-0.5 0.8]-7.5+y_drive)
        set(lhd3,'XData',[1 1.5]+4,'YData',[-0.5 0.8]+y_drive)
        set(lhd4,'XData',[1 1.5]+4,'YData',[-0.5 0.8]-7.5+y_drive)
        set(lhd5,'XData',[1 1.5]+8,'YData',[-0.5 0.8]+y_drive)
        set(lhd6,'XData',[1 1]+8,'YData',[-0.5 1]-7.5+y_drive)
        
        set(lhd1,'Color',rr)
        set(lhd2,'Color','k')
        set(lhd3,'Color','k')
        set(lhd4,'Color','k')
        set(lhd5,'Color','k')
        set(lhd6,'Color',bb)
        set(lht1,'Color',rr)
        set(lht2,'Color','k')
        set(lht3,'Color','k')
        set(lht4,'Color','k')
        set(lht5,'Color','k')
        set(lht6,'Color',bb)
        
        
    set(lhd1u,'Color',rr)
    set(lhd3u,'Color','k')
    set(lhd5u,'Color','k')
    
    set(lhd2l,'Color','k')
    set(lhd4l,'Color','k')
    set(lhd6l,'Color',bb)
    
    set(lhaau,'Color',rr)
    set(lhaal,'Color','k')
    set(lhabu,'Color','k')
    set(lhabl,'Color','k')
    set(lhacu,'Color','k')
    set(lhacl,'Color',bb)

    set(lhas1,'Color',rr)
    set(lhas2,'Color',rr)
    set(lhas3,'Color',rr)

    set(lhbs1,'Color','k')
    set(lhbs2,'Color','k')

    set(lhcs1,'Color',bb)

elseif sum(sw_data2(l,:) == [0 0 1 0 0 1])==6

    set(hDx,'FaceColor','w')
    set(hDy,'FaceColor',rr)
    set(hDz,'FaceColor',bb)
         
        set(lhd1,'XData',[1 1.5],'YData',[-0.5 0.8]+y_drive)
        set(lhd2,'XData',[1 1.5],'YData',[-0.5 0.8]-7.5+y_drive)
        set(lhd3,'XData',[1 1]+4,'YData',[-0.5 1]+y_drive)
        set(lhd4,'XData',[1 1.5]+4,'YData',[-0.5 0.8]-7.5+y_drive)
        set(lhd5,'XData',[1 1.5]+8,'YData',[-0.5 0.8]+y_drive)
        set(lhd6,'XData',[1 1]+8,'YData',[-0.5 1]-7.5+y_drive)
        
        set(lhd1,'Color','k')
        set(lhd2,'Color','k')
        set(lhd3,'Color',rr)
        set(lhd4,'Color','k')
        set(lhd5,'Color','k')
        set(lhd6,'Color',bb)
        set(lht1,'Color','k')
        set(lht2,'Color','k')
        set(lht3,'Color',rr)
        set(lht4,'Color','k')
        set(lht5,'Color','k')
        set(lht6,'Color',bb)
        
        
    set(lhd1u,'Color','k')
    set(lhd3u,'Color',rr)
    set(lhd5u,'Color','k')
    
    set(lhd2l,'Color','k')
    set(lhd4l,'Color','k')
    set(lhd6l,'Color',bb)
    
    set(lhaau,'Color','k')
    set(lhaal,'Color','k')
    set(lhabu,'Color',rr)
    set(lhabl,'Color','k')
    set(lhacu,'Color','k')
    set(lhacl,'Color',bb)

    set(lhas1,'Color','k')
    set(lhas2,'Color','k')
    set(lhas3,'Color','k')

    set(lhbs1,'Color',rr)
    set(lhbs2,'Color',rr)

    set(lhcs1,'Color',bb)

elseif sum(sw_data2(l,:) == [0 1 1 0 0 0])==6

    set(hDx,'FaceColor',bb)
    set(hDy,'FaceColor',rr)
    set(hDz,'FaceColor','w')
        
        set(lhd1,'XData',[1 1.5],'YData',[-0.5 0.8]+y_drive)
        set(lhd2,'XData',[1 1],'YData',[-0.5 1]-7.5+y_drive)
        set(lhd3,'XData',[1 1]+4,'YData',[-0.5 1]+y_drive)
        set(lhd4,'XData',[1 1.5]+4,'YData',[-0.5 0.8]-7.5+y_drive)
        set(lhd5,'XData',[1 1.5]+8,'YData',[-0.5 0.8]+y_drive)
        set(lhd6,'XData',[1 1.5]+8,'YData',[-0.5 0.8]-7.5+y_drive)
        
        set(lhd1,'Color','k')
        set(lhd2,'Color',bb)
        set(lhd3,'Color',rr)
        set(lhd4,'Color','k')
        set(lhd5,'Color','k')
        set(lhd6,'Color','k')
        set(lht1,'Color','k')
        set(lht2,'Color',bb)
        set(lht3,'Color',rr)
        set(lht4,'Color','k')
        set(lht5,'Color','k')
        set(lht6,'Color','k')
        
        
    set(lhd1u,'Color','k')
    set(lhd3u,'Color',rr)
    set(lhd5u,'Color','k')
    
    set(lhd2l,'Color',bb)
    set(lhd4l,'Color','k')
    set(lhd6l,'Color','k')
    
    set(lhaau,'Color','k')
    set(lhaal,'Color',bb)
    set(lhabu,'Color',rr)
    set(lhabl,'Color','k')
    set(lhacu,'Color','k')
    set(lhacl,'Color','k')

    set(lhas1,'Color',bb)
    set(lhas2,'Color',bb)
    set(lhas3,'Color',bb)

    set(lhbs1,'Color',rr)
    set(lhbs2,'Color',rr)

    set(lhcs1,'Color','k')

elseif sum(sw_data2(l,:) == [0 1 0 0 1 0])==6

    set(hDx,'FaceColor',bb)
    set(hDy,'FaceColor','w')
    set(hDz,'FaceColor',rr)
     
        set(lhd1,'XData',[1 1.5],'YData',[-0.5 0.8]+y_drive)
        set(lhd2,'XData',[1 1],'YData',[-0.5 1]-7.5+y_drive)
        set(lhd3,'XData',[1 1.5]+4,'YData',[-0.5 0.8]+y_drive)
        set(lhd4,'XData',[1 1.5]+4,'YData',[-0.5 0.8]-7.5+y_drive)
        set(lhd5,'XData',[1 1]+8,'YData',[-0.5 1]+y_drive)
        set(lhd6,'XData',[1 1.5]+8,'YData',[-0.5 0.8]-7.5+y_drive)
        
        set(lhd1,'Color','k')
        set(lhd2,'Color',bb)
        set(lhd3,'Color','k')
        set(lhd4,'Color','k')
        set(lhd5,'Color',rr)
        set(lhd6,'Color','k')
        set(lht1,'Color','k')
        set(lht2,'Color',bb)
        set(lht3,'Color','k')
        set(lht4,'Color','k')
        set(lht5,'Color',rr)
        set(lht6,'Color','k')
        
    set(lhd1u,'Color','k')
    set(lhd3u,'Color','k')
    set(lhd5u,'Color',rr)
    
    set(lhd2l,'Color',bb)
    set(lhd4l,'Color','k')
    set(lhd6l,'Color','k')
    
    set(lhaau,'Color','k')
    set(lhaal,'Color',bb)
    set(lhabu,'Color','k')
    set(lhabl,'Color','k')
    set(lhacu,'Color',rr)
    set(lhacl,'Color','k')

    set(lhas1,'Color',bb)
    set(lhas2,'Color',bb)
    set(lhas3,'Color',bb)

    set(lhbs1,'Color','k')
    set(lhbs2,'Color','k')

    set(lhcs1,'Color',rr)

elseif sum(sw_data2(l,:) == [0 0 0 1 1 0])==6

    set(hDx,'FaceColor','w')
    set(hDy,'FaceColor',bb)
    set(hDz,'FaceColor',rr)
     
        set(lhd1,'XData',[1 1.5],'YData',[-0.5 0.8]+y_drive)
        set(lhd2,'XData',[1 1.5],'YData',[-0.5 0.8]-7.5+y_drive)
        set(lhd3,'XData',[1 1.5]+4,'YData',[-0.5 0.8]+y_drive)
        set(lhd4,'XData',[1 1]+4,'YData',[-0.5 1]-7.5+y_drive)
        set(lhd5,'XData',[1 1]+8,'YData',[-0.5 1]+y_drive)
        set(lhd6,'XData',[1 1.5]+8,'YData',[-0.5 0.8]-7.5+y_drive)
        
        set(lhd1,'Color','k')
        set(lhd2,'Color','k')
        set(lhd3,'Color','k')
        set(lhd4,'Color',bb)
        set(lhd5,'Color',rr)
        set(lhd6,'Color','k')
        set(lht1,'Color','k')
        set(lht2,'Color','k')
        set(lht3,'Color','k')
        set(lht4,'Color',bb)
        set(lht5,'Color',rr)
        set(lht6,'Color','k')
        
    set(lhd1u,'Color','k')
    set(lhd3u,'Color','k')
    set(lhd5u,'Color',rr)
    
    set(lhd2l,'Color','k')
    set(lhd4l,'Color',bb)
    set(lhd6l,'Color','k')
    
    set(lhaau,'Color','k')
    set(lhaal,'Color','k')
    set(lhabu,'Color','k')
    set(lhabl,'Color',bb)
    set(lhacu,'Color',rr)
    set(lhacl,'Color','k')

    set(lhas1,'Color','k')
    set(lhas2,'Color','k')
    set(lhas3,'Color','k')

    set(lhbs1,'Color',bb)
    set(lhbs2,'Color',bb)

    set(lhcs1,'Color',rr)

elseif sum(sw_data2(l,:) == [1 0 0 1 0 0])==6

    set(hDx,'FaceColor',rr)
    set(hDy,'FaceColor',bb)
    set(hDz,'FaceColor','w')
     
        set(lhd1,'XData',[1 1],'YData',[-0.5 1]+y_drive)
        set(lhd2,'XData',[1 1.5],'YData',[-0.5 0.8]-7.5+y_drive)
        set(lhd3,'XData',[1 1.5]+4,'YData',[-0.5 0.8]+y_drive)
        set(lhd4,'XData',[1 1]+4,'YData',[-0.5 1]-7.5+y_drive)
        set(lhd5,'XData',[1 1.5]+8,'YData',[-0.5 0.8]+y_drive)
        set(lhd6,'XData',[1 1.5]+8,'YData',[-0.5 0.8]-7.5+y_drive)
        
        set(lhd1,'Color',rr)
        set(lhd2,'Color','k')
        set(lhd3,'Color','k')
        set(lhd4,'Color',bb)
        set(lhd5,'Color','k')
        set(lhd6,'Color','k')
        set(lht1,'Color',rr)
        set(lht2,'Color','k')
        set(lht3,'Color','k')
        set(lht4,'Color',bb)
        set(lht5,'Color','k')
        set(lht6,'Color','k')
        
    set(lhd1u,'Color',rr)
    set(lhd3u,'Color','k')
    set(lhd5u,'Color','k')
    
    set(lhd2l,'Color','k')
    set(lhd4l,'Color',bb)
    set(lhd6l,'Color','k')
    
    set(lhaau,'Color',rr)
    set(lhaal,'Color','k')
    set(lhabu,'Color','k')
    set(lhabl,'Color',bb)
    set(lhacu,'Color','k')
    set(lhacl,'Color','k')

    set(lhas1,'Color',rr)
    set(lhas2,'Color',rr)
    set(lhas3,'Color',rr)

    set(lhbs1,'Color',bb)
    set(lhbs2,'Color',bb)

    set(lhcs1,'Color','k')

else
    set(hDx,'FaceColor','w')
    set(hDy,'FaceColor','w')
    set(hDz,'FaceColor','w')
     
        set(lhd1,'XData',[1 1.5],'YData',[-0.5 0.8]+y_drive)
        set(lhd2,'XData',[1 1.5],'YData',[-0.5 0.8]-7.5+y_drive)
        set(lhd3,'XData',[1 1.5]+4,'YData',[-0.5 0.8]+y_drive)
        set(lhd4,'XData',[1 1.5]+4,'YData',[-0.5 0.8]-7.5+y_drive)
        set(lhd5,'XData',[1 1.5]+8,'YData',[-0.5 0.8]+y_drive)
        set(lhd6,'XData',[1 1.5]+8,'YData',[-0.5 0.8]-7.5+y_drive)
        
        set(lhd1,'Color','k')
        set(lhd2,'Color','k')
        set(lhd3,'Color','k')
        set(lhd4,'Color','k')
        set(lhd5,'Color','k')
        set(lhd6,'Color','k')
        set(lht1,'Color','k')
        set(lht2,'Color','k')
        set(lht3,'Color','k')
        set(lht4,'Color','k')
        set(lht5,'Color','k')
        set(lht6,'Color','k')
        
    set(lhd1u,'Color','k')
    set(lhd3u,'Color','k')
    set(lhd5u,'Color','k')
    
    set(lhd2l,'Color','k')
    set(lhd4l,'Color','k')
    set(lhd6l,'Color','k')
    
    set(lhaau,'Color','k')
    set(lhaal,'Color','k')
    set(lhabu,'Color','k')
    set(lhabl,'Color','k')
    set(lhacu,'Color','k')
    set(lhacl,'Color','k')

    set(lhas1,'Color','k')
    set(lhas2,'Color','k')
    set(lhas3,'Color','k')

    set(lhbs1,'Color','k')
    set(lhbs2,'Color','k')

    set(lhcs1,'Color','k')

 end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


    thMR = thM + thRotation(l);
    thML = -thRotation(l);
    thML1 = thRotation(l);
    
    theta = linspace(0,2*pi,100)+thML(1);


    % north
    
    set(hMN,'Vertices',[[rOM*sin(fliplr(thM(1)))*sin(thML(1)+pi) rOM*cos(fliplr(thMR)) rOM*sin(fliplr(thM(1)))*sin(thML(1))]'*motor_scale+x_motor [rOM*sin(fliplr(thM(1)))*cos(thML(1)+pi) rOM*sin(fliplr(thMR)) rOM*sin(fliplr(thM(1)))*cos(thML(1))]'*motor_scale+y_motor]);

    % south
    
    set(hMS,'Vertices',[-[rOM*sin(fliplr(thM(1)))*sin(thML(1)+pi) rOM*cos(fliplr(thMR)) rOM*sin(fliplr(thM(1)))*sin(thML(1))]'*motor_scale+x_motor -[rOM*sin(fliplr(thM(1)))*cos(thML(1)+pi) rOM*sin(fliplr(thMR)) rOM*sin(fliplr(thM(1)))*cos(thML(1))]'*motor_scale+y_motor]);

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



    pause(0.002)
    
    drawnow
    
    
end
 
