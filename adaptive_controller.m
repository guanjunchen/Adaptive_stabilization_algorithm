function [sys,x0,str,ts] = adaptive_controller(t,x,u,flag)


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
h2 =0.0045;
h3 =0.021;


d1=2;
p1=6;
w2=-1;
b=2;

theta1=u(1);
d_theta1=u(2);
theta2=u(3);
d_theta2=u(4);

n1jian=u(5);
n2jian=u(6);
n3jian=u(7);
n4jian=u(8);
n5jian=u(9);
n6jian=u(10);
n7jian=u(11);
n8jian=u(12);
n9jian=u(13);
n10jian=u(14);
  
  temp1=(-2*w2/b)*(d1*(d_theta1+0.5*d_theta2)+p1*(theta1+0.5*theta2));
  
  temp2=-sin(theta2)*(2*d_theta1*d_theta2+d_theta2*d_theta2)*n1jian-g*sin(theta1)*n2jian+((4*w2-b)/b)*g*sin(theta1+theta2)*n3jian;
  
  temp3=-sign(d_theta1+0.5*d_theta2)*abs((1/b)*sin(theta2)*d_theta1*d_theta1)*n4jian-sign(d_theta1+0.5*d_theta2)*abs((4/b)*sin(theta2)*cos(theta2)*d_theta1*d_theta1)*n5jian;
  
  temp4=-sign(d_theta1+0.5*d_theta2)*abs((1/b)*sin(theta2)*(d_theta1*d_theta2+0.5*d_theta2*d_theta2))*n6jian;
  
  temp5=-sign(d_theta1+0.5*d_theta2)*abs(2*sin(theta2)*cos(theta2)*(d_theta1*d_theta2+0.5*d_theta2*d_theta2))*n7jian;
  
  temp6=-sign(d_theta1+0.5*d_theta2)*abs(3*sin(theta2)*cos(theta2)*cos(theta2)*(d_theta1*d_theta2+0.5*d_theta2*d_theta2))*n8jian;
   
  temp7=-sign(d_theta1+0.5*d_theta2)*abs((1/b)*g*sin(theta1+theta2))*n9jian-sign(d_theta1+0.5*d_theta2)*abs((4/b)*g*cos(theta2)*sin(theta1+theta2))*n10jian;
 
  v1=temp1+temp2+temp3+temp4+temp5+temp6+temp7;  


sys(1)=v1;





% end mdlOutputs

