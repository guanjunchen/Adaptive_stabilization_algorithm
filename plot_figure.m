close all;


figure 
subplot(2,1,1)
plot(out.t,out.state(:,1),'k','LineWidth',1.2);
hold on
plot(out.t,out.state(:,3),'--b','LineWidth',1.2);
set(gca,'FontName','Times New Roman','FontSize',10);
xlabel('time(s)','FontSize',12);
ylabel('${\textit{\textbf{q}}}(\mathrm{rad})$','Interpreter','latex','FontSize',12);%,\omega角速度 
legend('${\theta}_{1}$','${\theta}_{2}$','Interpreter','latex','Location','southeast','FontSize',10);
hold on

subplot(2,1,2)
plot(out.t,out.state(:,2),'k','LineWidth',1.2);
hold on
plot(out.t,out.state(:,4),'--b','LineWidth',1.2);
set(gca,'FontName','Times New Roman','FontSize',10);
xlabel('time(s)','FontSize',12);
ylabel('$\dot{\textit{\textbf{q}}}(\mathrm{rad/s})$','Interpreter','latex','FontSize',12);%,\omega角速度 
legend('$\dot{\theta}_{1}$','$\dot{\theta}_{2}$','Interpreter','latex','Location','southeast','FontSize',10);
hold on

% subplot(3,1,1)
% plot(out.t,out.state(:,1),'k','LineWidth',1.2);
% hold on
% plot(out.t,out.state(:,3),'--b','LineWidth',1.2);
% set(gca,'FontName','Times New Roman','FontSize',10);
% xlabel('time(s)','FontSize',12);
% ylabel('${\textit{\textbf{q}}}(\mathrm{rad})$','Interpreter','latex','FontSize',12);%,\omega角速度 
% legend('${\theta}_{1}$','${\theta}_{2}$','Interpreter','latex','Location','southeast','FontSize',10);
% hold on
% subplot(3,1,2)
% plot(out.t,out.state(:,2),'k','LineWidth',1.2);
% hold on
% plot(out.t,out.state(:,4),'--b','LineWidth',1.2);
% set(gca,'FontName','Times New Roman','FontSize',10);
% xlabel('time(s)','FontSize',12);
% ylabel('$\dot{\textit{\textbf{q}}}(\mathrm{rad/s})$','Interpreter','latex','FontSize',12);%,\omega角速度 
% legend('$\dot{\theta}_{1}$','$\dot{\theta}_{2}$','Interpreter','latex','Location','southeast','FontSize',10);
% hold on
% subplot(3,1,3)
% plot(out.tout,out.controller(:,1),'k','LineWidth',1.2);
% set(gca,'FontName','Times New Roman','FontSize',10);
% xlabel('time(s)','FontSize',12);
% ylabel('$u_{1}(\mathrm{N\cdot m})$','Interpreter','latex','FontSize',12)




figure 
plot(out.t,out.state(:,1),'k','LineWidth',1.2);
hold on
plot(out.t,out.state(:,3),'--b','LineWidth',1.2);
set(gca,'FontName','Times New Roman','FontSize',10);
xlabel('time(s)','FontSize',10);
ylabel('${\textit{\textbf{q}}}(\mathrm{rad})$','Interpreter','latex','FontSize',10);%,\omega角速度 
legend('${\theta}_{1}$','${\theta}_{2}$','Interpreter','latex','Location','southeast','FontSize',10);
hold on

figure 
plot(out.t,out.state(:,2),'k','LineWidth',1.2);
hold on
plot(out.t,out.state(:,4),'--b','LineWidth',1.2);
set(gca,'FontName','Times New Roman','FontSize',10);
xlabel('time(s)','FontSize',10);
ylabel('$\dot{\textit{\textbf{q}}}(\mathrm{rad/s})$','Interpreter','latex','FontSize',10);%,\omega角速度 
legend('$\dot{\theta}_{1}$','$\dot{\theta}_{2}$','Interpreter','latex','Location','southeast','FontSize',10);
hold on

figure 
plot(out.tout,out.controller(:,1),'k','LineWidth',1.2);
set(gca,'FontName','Times New Roman','FontSize',10);
xlabel('time(s)','FontSize',10);
ylabel('$u_{1}(\mathrm{N\cdot m})$','Interpreter','latex','FontSize',10)




