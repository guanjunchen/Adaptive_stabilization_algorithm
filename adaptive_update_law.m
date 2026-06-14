function [sys,x0,str,ts] =adaptive_update_law(t,x,u,flag)


switch flag,

  %%%%%%%%%%%%%%%%%%
  % Initialization %
  %%%%%%%%%%%%%%%%%%
  case 0,
    [sys,x0,str,ts]=mdlInitializeSizes;
  %%%%%%%%%%%%%%%
  case 1,
    sys=mdlDerivatives(t,x,u);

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

sizes.NumContStates  = 10;
sizes.NumDiscStates  = 0;
sizes.NumOutputs     = 10;
sizes.NumInputs      = 4;
sizes.DirFeedthrough = 1;
sizes.NumSampleTimes = 1;   % at least one sample time is needed

sys = simsizes(sizes);
x0=[0;0;0;0;0;0;0;0;0;0];
% m10=0.6;
% m20=0.4;
% l10=0.3;
% l20=0.2;
% h10=(m10/3+m20)*l10*l10;
% h20=(m20/3)*l20*l20;
% h30=(m20/2)*l10*l20;
% h40=m20*l10+(m10/2)*l10;
% h50=(m20/2)*l20;
% g=9.8;
% 
% d1=2;
% p1=6;
% w2=-1;
% b=2;

% h2m=h20;
% h3M=h30;
% x0  =[h30;h40;h50;
%     abs((4*h20+b*(h10-h20))*h30/(h2m-h3M));
%     abs(h30*h30/(h2m-h3M));
%     abs((8*h20*h20+b*h10*h20)*h30/(h2m-h3M)^2);
%     abs(h20*h30*h30/(h2m-h3M)^2); abs(h30*h30*h30/(h2m-h3M)^2);
%     abs((4*h20+b*(h10-h20))*h50/(h2m-h3M));
%     abs(h50*h30/(h2m-h3M))];
 
% emcl=0.01;
% x0  =[h30;h40;h50;
%     abs((4*h20+b*(h10-h20))*h30/emcl);
%     abs(h30*h30/emcl);
%     abs((8*h20*h20+b*h10*h20)*h30/emcl^2);
%     abs(h20*h30*h30/emcl^2); 
%     abs(h30*h30*h30/emcl^2);
%     abs((4*h20+b*(h10-h20))*h50/emcl);
%     abs(h50*h30/emcl)];

%
% str is always an empty matrix
%
str = [];

%
% initialize the array of sample times
%
ts  = [0 0];


% end mdlInitializeSizes

function sys=mdlDerivatives(t,x,u)

% n1jian=x(1);
% n2jian=x(2);
% n3jian=x(3);
% n4jian=x(4);
% n5jian=x(5);
% n6jian=x(6);
% n7jian=x(7);
% n8jian=x(8);
% n9jian=x(9);
% n10jian=x(10);

theta1=u(1);
d_theta1=u(2);
theta2=u(3);
d_theta2=u(4);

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


% sys(1)=0.001*abs((b/(2*w2))*(d_theta1+0.5*d_theta2))*abs((-4/b)*sin(theta2)*d_theta1*d_theta1);
% sys(2)=0.001*abs((b/(2*w2))*(d_theta1+0.5*d_theta2))*abs(-g*sin(theta1));
% sys(3)=0.001*abs((b/(2*w2))*(d_theta1+0.5*d_theta2))*abs((4*w2/b+4/b-1)*g*sin(theta1+theta2));
% 
% sys(4)=0.001*abs((b/(2*w2))*(d_theta1+0.5*d_theta2))*abs(sin(theta2)*(d_theta1*d_theta2+0.5*d_theta2*d_theta2)/(b*(h2-h3*cos(theta2))^2));
% 
% sys(5)=0.001*abs((b/(2*w2))*(d_theta1+0.5*d_theta2))*abs(2*h2*h3*sin(theta2)*cos(theta2)*(d_theta1*d_theta2+0.5*d_theta2*d_theta2)/(b*(h2-h3*cos(theta2))^2));
% sys(6)=0.001*abs((b/(2*w2))*(d_theta1+0.5*d_theta2))*abs(h3*cos(theta2)*cos(theta2)*sin(theta2)*(d_theta1*d_theta2+0.5*d_theta2*d_theta2)/(b*(h2-h3*cos(theta2))^2));
% sys(7)=0.001*abs((b/(2*w2))*(d_theta1+0.5*d_theta2))*abs(sin(theta2)*d_theta1*d_theta1/(b*(h2-h3*cos(theta2))));
% sys(8)=0.001*abs((b/(2*w2))*(d_theta1+0.5*d_theta2))*abs(h3*sin(theta2)*cos(theta2)*d_theta1*d_theta1/(b*(h2-h3*cos(theta2))));
% 
% sys(9)=0.001*abs((b/(2*w2))*(d_theta1+0.5*d_theta2))*abs(g*sin(theta1+theta2)/(b*(h2-h3*cos(theta2)))); 
% sys(10)=0.001*abs((b/(2*w2))*(d_theta1+0.5*d_theta2))*abs(g*sin(theta1+theta2)*cos(theta2)/(b*(h2-h3*cos(theta2)))); 


sys(1)=0.0001*abs((b/(2*w2))*(d_theta1+0.5*d_theta2))*abs((-4/b)*sin(theta2)*d_theta1*d_theta1);
sys(2)=0.0001*abs((b/(2*w2))*(d_theta1+0.5*d_theta2))*abs(-g*sin(theta1));
sys(3)=0.0001*abs((b/(2*w2))*(d_theta1+0.5*d_theta2))*abs((4*w2/b+4/b-1)*g*sin(theta1+theta2));

sys(4)=0.0001*abs((b/(2*w2))*(d_theta1+0.5*d_theta2))*abs(sin(theta2)*(d_theta1*d_theta2+0.5*d_theta2*d_theta2)/(b*(h2-h3*cos(theta2))^2));

sys(5)=0.0001*abs((b/(2*w2))*(d_theta1+0.5*d_theta2))*abs(2*h2*h3*sin(theta2)*cos(theta2)*(d_theta1*d_theta2+0.5*d_theta2*d_theta2)/(b*(h2-h3*cos(theta2))^2));
sys(6)=0.0001*abs((b/(2*w2))*(d_theta1+0.5*d_theta2))*abs(h3*cos(theta2)*cos(theta2)*sin(theta2)*(d_theta1*d_theta2+0.5*d_theta2*d_theta2)/(b*(h2-h3*cos(theta2))^2));
sys(7)=0.0001*abs((b/(2*w2))*(d_theta1+0.5*d_theta2))*abs(sin(theta2)*d_theta1*d_theta1/(b*(h2-h3*cos(theta2))));
sys(8)=0.0001*abs((b/(2*w2))*(d_theta1+0.5*d_theta2))*abs(h3*sin(theta2)*cos(theta2)*d_theta1*d_theta1/(b*(h2-h3*cos(theta2))));

sys(9)=0.0001*abs((b/(2*w2))*(d_theta1+0.5*d_theta2))*abs(g*sin(theta1+theta2)/(b*(h2-h3*cos(theta2)))); 
sys(10)=0.0001*abs((b/(2*w2))*(d_theta1+0.5*d_theta2))*abs(g*sin(theta1+theta2)*cos(theta2)/(b*(h2-h3*cos(theta2)))); 


%=============================================================================
% mdlOutputs
% Return the block outputs.
%=============================================================================
%
function sys=mdlOutputs(t,x,u)

  sys(1)=x(1);
  sys(2)=x(2);
  sys(3)=x(3);
  sys(4)=x(4);
  sys(5)=x(5);
  sys(6)=x(6);
  sys(7)=x(7);
  sys(8)=x(8);
  sys(9)=x(9);
  sys(10)=x(10);






% end mdlOutputs

