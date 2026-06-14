function [sys,x0,str,ts] = controller(t,x,u,flag)


switch flag,

  %%%%%%%%%%%%%%%%%%
  % Initialization %
  %%%%%%%%%%%%%%%%%%
  case 0,
    [sys,x0,str,ts]=mdlInitializeSizes;

  %%%%%%%%%%%
  % Outputs %
  %%%%%%%%%%%
  case 3,
    sys=mdlOutputs(t,x,u);

  %%%%%%%%%%%%%%%%%%%%%%%
  % GetTimeOfNextVarHit %
  %%%%%%%%%%%%%%%%%%%%%%%
  case {2,4,9}
    sys=[];

  %%%%%%%%%%%%%%%%%%%%
  % Unexpected flags %
  %%%%%%%%%%%%%%%%%%%%
  otherwise
    DAStudio.error('Simulink:blocks:unhandledFlag', num2str(flag));

end

%=============================================================================
% mdlInitializeSizes
% Return the sizes, initial conditions, and sample times for the S-function.
%=============================================================================
%
function [sys,x0,str,ts]=mdlInitializeSizes


sizes = simsizes;

sizes.NumContStates  = 0;
sizes.NumDiscStates  = 0;
sizes.NumOutputs     = 2;
sizes.NumInputs      = 5;
sizes.DirFeedthrough = 1;
sizes.NumSampleTimes = 0;   % at least one sample time is needed

sys = simsizes(sizes);


%
% initialize the initial conditions
%
x0  =[];

%
% str is always an empty matrix
%
str = [];

%
% initialize the array of sample times
%
ts  = [];


% end mdlInitializeSizes



%=============================================================================
% mdlOutputs
% Return the block outputs.
%=============================================================================
%
function sys=mdlOutputs(t,x,u)

%模型参数
% h1 =0.06;
% h2 =0.0045;
% h3 =0.021;
% h4 =0.31;
% h5 =0.06;



% m1=0.6;
% m2=0.4;
% l1=0.3;
% l2=0.2;
% lC1=0.15;
% lC2=0.1;%原值0.13
% IO1=0.025;
% IO2=0.0045;
% h1=IO1+m2*l1*l1;
% h2=IO2;
% h3=m2*l1*lC2;
% h4=m2*l1+m1*lC1;
% h5=m2*lC2;


m1=0.55;
m2=0.45;
l1=0.3;
%l2=0.2;
lC1=0.18;
lC2=0.13;%原值0.13
IO1=0.025;
IO2=0.0045;
h1=IO1+m2*l1*l1;
h2=IO2;
h3=m2*l1*lC2;
h4=m2*l1+m1*lC1;
h5=m2*lC2;




% m1=0.6;
% m2=0.4;
% l1=0.3;
% l2=0.2;
% h1=(m1/3+m2)*l1*l1;
% h2=(m2/3)*l2*l2;
% h3=(m2/2)*l1*l2;
% h4=m2*l1+(m1/2)*l1;
% h5=(m2/2)*l2;
g=9.8;

% d1=2;
% p1=6;
d1=1;
p1=2;
w2=-1;
b=2;

theta1=u(1);
d_theta1=u(2);
theta2=u(3);
d_theta2=u(4);

  my1=h1+h2+2*h3*cos(theta2);
  my2=h2+h3*cos(theta2);
 
  
  temp1=-h3*sin(theta2)*(2*d_theta1*d_theta2+d_theta2*d_theta2)-g*(h4*sin(theta1)+h5*sin(theta1+theta2));
  
  m11ba=(2*my2*my2+b*(h1*h2-h3*h3*cos(theta2)*cos(theta2)))/(w2*(h2-h3*cos(theta2)));
  
%   dm11ba=2*h3*sin(theta2)/w2+b*h3*h3*sin(2*theta2)/(w2*(h2-h3*cos(theta2)))+h3*sin(theta2)*(8*h2*h2+b*(h1*h2-h3*h3*cos(theta2)*cos(theta2)))/(w2*(h2-h3*cos(theta2))*(h2-h3*cos(theta2)));
  dm11ba=2*h3*sin(theta2)/w2+h3*sin(theta2)*(-8*h2*h2-b*h3*h3*cos(theta2)*cos(theta2)+2*b*h2*h3*cos(theta2)-b*h1*h2)/(w2*(h2-h3*cos(theta2))*(h2-h3*cos(theta2)));
  
  temp2=(-1/b)*(dm11ba*w2-2*h3*sin(theta2))*(d_theta1*d_theta2+0.5*d_theta2*d_theta2);
  
  temp3=h3*sin(theta2)*d_theta1*d_theta1*(2*my1*my2+w2*m11ba*(h1-h2))/(b*(h1*h2-h3*h3*cos(theta2)*cos(theta2)));
  
  temp4=(-2*w2/b)*(d1*(d_theta1+0.5*d_theta2)+p1*(theta1+0.5*theta2));
  
  temp5=2*g*h5*sin(theta1+theta2)*(2*w2/b-(2*my1*my2+w2*m11ba*(h1-h2))/(2*b*(h1*h2-h3*h3*cos(theta2)*cos(theta2))));
 
 
  v1=temp1+temp2+temp3+temp4+temp5;  


sys(1)=v1;
sys(2)=u(5);


% end mdlOutputs

