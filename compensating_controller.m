function [sys,x0,str,ts] = compensating_controller(t,x,u,flag)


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
sizes.NumOutputs     = 1;
sizes.NumInputs      = 14;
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
m1=0.55;
m2=0.45;
l1=0.3;
l2=0.2;
lC1=0.18;
lC2=0.13;%原值0.13
IO1=0.025;
IO2=0.0045;
h1=IO1+m2*l1*l1;
h2=IO2;
h3=m2*l1*lC2;
h4=m2*l1+m1*lC1;
h5=m2*lC2;
% h2 =0.0045;
% h3 =0.021;

g=9.8;

% d1=2;
% p1=6;
w2=-1;
b=2;



theta1=u(1);
d_theta1=u(2);
theta2=u(3);
d_theta2=u(4);



n1=u(5);
n2=u(6);
n3=u(7);
n4=u(8);
n5=u(9);
n6=u(10);
n7=u(11);
n8=u(12);
n9=u(13);
n10=u(14);

deta_u=-n1*sign((b/(2*w2))*(d_theta1+0.5*d_theta2))*abs((-4/b)*sin(theta2)*d_theta1*d_theta1)-n2*sign((b/(2*w2))*(d_theta1+0.5*d_theta2))*abs(g*sin(theta1))-n3*sign((b/(2*w2))*(d_theta1+0.5*d_theta2))*abs((4*w2/b+4/b-1)*g*sin(theta1+theta2))-n4*sign((b/(2*w2))*(d_theta1+0.5*d_theta2))*abs(sin(theta2)*(d_theta1*d_theta2+0.5*d_theta2*d_theta2)/(b*(h2-h3*cos(theta2))^2))-n5*sign((b/(2*w2))*(d_theta1+0.5*d_theta2))*abs(2*h2*h3*sin(theta2)*cos(theta2)*(d_theta1*d_theta2+0.5*d_theta2*d_theta2)/(b*(h2-h3*cos(theta2))^2))-n6*sign((b/(2*w2))*(d_theta1+0.5*d_theta2))*abs(h3*cos(theta2)*cos(theta2)*sin(theta2)*(d_theta1*d_theta2+0.5*d_theta2*d_theta2)/(b*(h2-h3*cos(theta2))^2))-n7*sign((b/(2*w2))*(d_theta1+0.5*d_theta2))*abs(sin(theta2)*d_theta1*d_theta1/(b*(h2-h3*cos(theta2))))-n8*sign((b/(2*w2))*(d_theta1+0.5*d_theta2))*abs(h3*sin(theta2)*cos(theta2)*d_theta1*d_theta1/(b*(h2-h3*cos(theta2))))-n9*sign((b/(2*w2))*(d_theta1+0.5*d_theta2))*abs(g*sin(theta1+theta2)/(b*(h2-h3*cos(theta2))))-n10*sign((b/(2*w2))*(d_theta1+0.5*d_theta2))*abs(g*sin(theta1+theta2)*cos(theta2)/(b*(h2-h3*cos(theta2))));
% 
% deta_u=-n1*sign((b/(2*w2))*(d_theta1+0.5*d_theta2))*abs((-4/b)*sin(theta2)*d_theta1*d_theta1)-n2*sign((b/(2*w2))*(d_theta1+0.5*d_theta2))*abs(-g*sin(theta1))-n3*sign((b/(2*w2))*(d_theta1+0.5*d_theta2))*abs((4*w2/b+4/b-1)*g*sin(theta1+theta2))-n4*sign((b/(2*w2))*(d_theta1+0.5*d_theta2))*abs(sin(theta2)*(d_theta1*d_theta2+0.5*d_theta2*d_theta2)/b)-n5*sign((b/(2*w2))*(d_theta1+0.5*d_theta2))*abs(2*h2*h3*sin(theta2)*cos(theta2)*(d_theta1*d_theta2+0.5*d_theta2*d_theta2)/b)-n6*sign((b/(2*w2))*(d_theta1+0.5*d_theta2))*abs(h3*cos(theta2)*cos(theta2)*sin(theta2)*(d_theta1*d_theta2+0.5*d_theta2*d_theta2)/b)-n7*sign((b/(2*w2))*(d_theta1+0.5*d_theta2))*abs(sin(theta2)*d_theta1*d_theta1/b)-n8*sign((b/(2*w2))*(d_theta1+0.5*d_theta2))*abs(h3*sin(theta2)*cos(theta2)*d_theta1*d_theta1/b)-n9*sign((b/(2*w2))*(d_theta1+0.5*d_theta2))*abs(g*sin(theta1+theta2)/b)-n10*sign((b/(2*w2))*(d_theta1+0.5*d_theta2))*abs(g*sin(theta1+theta2)*cos(theta2)/b);


sys(1)= deta_u;

  
  

% end mdlOutputs

