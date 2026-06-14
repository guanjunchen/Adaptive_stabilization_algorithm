close all;

figure 
subplot(3,1,1)
plot(out.tout,out.state_1(:,1),'k','LineWidth',1.2);
hold on
plot(out.tout,out.state_1(:,3),'--b','LineWidth',1.2);
set(gca,'FontName','Times New Roman','FontSize',10);
xlabel('time(s)','FontSize',12);
ylabel('${\textit{\textbf{q}}}(\mathrm{rad})$','Interpreter','latex','FontSize',12);%,\omega角速度 
legend('${\theta}_{1}$','${\theta}_{2}$','Interpreter','latex','Location','southeast','FontSize',10);
hold on


subplot(3,1,2)
plot(out.tout,out.state_1(:,2),'k','LineWidth',1.2);
hold on
plot(out.tout,out.state_1(:,4),'--b','LineWidth',1.2);
set(gca,'FontName','Times New Roman','FontSize',10);
xlabel('time(s)','FontSize',12);
ylabel('$\dot{\textit{\textbf{q}}}(\mathrm{rad/s})$','Interpreter','latex','FontSize',12);%,\omega角速度 
legend('$\dot{\theta}_{1}$','$\dot{\theta}_{2}$','Interpreter','latex','Location','southeast','FontSize',10);
hold on


subplot(3,1,3)
plot(out.tout,out.controller_adaptive,'k','LineWidth',1.2);
set(gca,'FontName','Times New Roman','FontSize',10);
xlabel('time(s)','FontSize',12);
ylabel('$u_{1}(\mathrm{N\cdot m})$','Interpreter','latex','FontSize',12)



figure 
plot(out.tout,out.state_1(:,1),'k','LineWidth',1.2);
hold on
plot(out.tout,out.state_1(:,3),'--b','LineWidth',1.2);
set(gca,'FontName','Times New Roman','FontSize',10);
xlabel('time(s)','FontSize',10);
ylabel('${\textit{\textbf{q}}}(\mathrm{rad})$','Interpreter','latex','FontSize',10);%,\omega角速度 
legend('${\theta}_{1}$','${\theta}_{2}$','Interpreter','latex','Location','southeast','FontSize',10);
hold on

figure 
plot(out.tout,out.state_1(:,2),'k','LineWidth',1.2);
hold on
plot(out.tout,out.state_1(:,4),'--b','LineWidth',1.2);
set(gca,'FontName','Times New Roman','FontSize',10);
xlabel('time(s)','FontSize',10);
ylabel('$\dot{\textit{\textbf{q}}}(\mathrm{rad/s})$','Interpreter','latex','FontSize',10);%,\omega角速度 
legend('$\dot{\theta}_{1}$','$\dot{\theta}_{2}$','Interpreter','latex','Location','southeast','FontSize',10);
hold on

figure 
plot(out.tout,out.controller_adaptive,'k','LineWidth',1.2);
set(gca,'FontName','Times New Roman','FontSize',10);
xlabel('time(s)','FontSize',10);
ylabel('$u_{1}(\mathrm{N\cdot m})$','Interpreter','latex','FontSize',10)


figure 
plot(out.tout,out.controller_adaptive,'k','LineWidth',1.2);
set(gca,'FontName','Times New Roman','FontSize',10);
xlabel('time(s)','FontSize',10);
ylabel('$u_{1}(\mathrm{N\cdot m})$','Interpreter','latex','FontSize',10)

figure 
subplot(3,1,1)
plot(out.tout,out.adaptive_law(:,1),'b','LineWidth',1.0);
hold on
plot(out.tout,out.adaptive_law(:,2),'--g','LineWidth',1.0);
hold on
plot(out.tout,out.adaptive_law(:,3),'-.r','LineWidth',1.0);
hold on
plot(out.tout,out.adaptive_law(:,4),':k','LineWidth',1.0);
hold on
xlabel('time(s)','FontSize',10);
ylabel('Adaptive law','FontSize',10);
legend('$\hat{n}_{1}$','$\hat{n}_{2}$','$\hat{n}_{3}$','$\hat{n}_{4}$','Interpreter', 'Latex','Location','best','FontName','Times New Roman','FontSize',10 );
set(gca,'FontName','Times New Roman','FontSize',10);
subplot(3,1,2)
plot(out.tout,out.adaptive_law(:,5),'b','LineWidth',1.0);
hold on
plot(out.tout,out.adaptive_law(:,6),'--g','LineWidth',1.0);
hold on
plot(out.tout,out.adaptive_law(:,7),'-.r','LineWidth',1.0);
hold on
plot(out.tout,out.adaptive_law(:,8),':k','LineWidth',1.0);
hold on
xlabel('time(s)','FontSize',10);
ylabel('Adaptive law','FontSize',10);
legend('$\hat{n}_{5}$','$\hat{n}_{6}$','$\hat{n}_{7}$','$\hat{n}_{8}$','Interpreter', 'Latex','Location','best','FontName','Times New Roman','FontSize',10 );
set(gca,'FontName','Times New Roman','FontSize',10);
subplot(3,1,3)
plot(out.tout,out.adaptive_law(:,9),'b','LineWidth',1.0);
hold on
plot(out.tout,out.adaptive_law(:,10),'--g','LineWidth',1.0);
hold on
xlabel('time(s)','FontSize',10);
ylabel('Adaptive law','FontSize',10);
legend('$\hat{n}_{9}$','$\hat{n}_{10}$','Interpreter', 'Latex','Location','best','FontName','Times New Roman','FontSize',10 );
set(gca,'FontName','Times New Roman','FontSize',10);




figure
plot(out.tout,out.adaptive_law(:,1),'b','LineWidth',1.0);
hold on
plot(out.tout,out.adaptive_law(:,2),'--g','LineWidth',1.0);
hold on
plot(out.tout,out.adaptive_law(:,3),'-.r','LineWidth',1.0);
hold on
plot(out.tout,out.adaptive_law(:,4),':k','LineWidth',1.0);
hold on
plot(out.tout,out.adaptive_law(:,5),'b','LineWidth',1.0);
hold on
plot(out.tout,out.adaptive_law(:,6),'--g','LineWidth',1.0);
hold on
plot(out.tout,out.adaptive_law(:,7),'-.r','LineWidth',1.0);
hold on
plot(out.tout,out.adaptive_law(:,8),':k','LineWidth',1.0);
hold on
plot(out.tout,out.adaptive_law(:,9),':.b','LineWidth',1.0);
hold on
plot(out.tout,out.adaptive_law(:,10),'--g','LineWidth',1.0);
hold on
xlabel('time(s)','FontSize',10);
ylabel('Adaptive law','FontSize',10);
legend('$\hat{n}_{1}$','$\hat{n}_{2}$','$\hat{n}_{3}$','$\hat{n}_{4}$','$\hat{n}_{5}$','$\hat{n}_{6}$','$\hat{n}_{7}$','$\hat{n}_{8}$','$\hat{n}_{9}$','$\hat{n}_{10}$','Interpreter', 'Latex','Location','best','FontName','Times New Roman','FontSize',10 );
set(gca,'FontName','Times New Roman','FontSize',10);



figure
plot(out.tout,out.adaptive_law(:,1),'b','LineWidth',1.0);
hold on
plot(out.tout,out.adaptive_law(:,2),'--g','LineWidth',1.0);
hold on
plot(out.tout,out.adaptive_law(:,3),'-.r','LineWidth',1.0);
hold on
plot(out.tout,out.adaptive_law(:,4),':k','LineWidth',1.0);
hold on
xlabel('time(s)','FontSize',10);
%ylabel('Adaptive law','FontSize',10);
legend('$\hat{n}_{1}$','$\hat{n}_{2}$','$\hat{n}_{3}$','$\hat{n}_{4}$','Interpreter', 'Latex','Location','best','FontName','Times New Roman','FontSize',10 );
set(gca,'FontName','Times New Roman','FontSize',10);


figure
plot(out.tout,out.adaptive_law(:,5),'b','LineWidth',1.0);
hold on
plot(out.tout,out.adaptive_law(:,6),'--g','LineWidth',1.0);
hold on
plot(out.tout,out.adaptive_law(:,7),'-.r','LineWidth',1.0);
hold on
plot(out.tout,out.adaptive_law(:,8),':k','LineWidth',1.0);
hold on
xlabel('time(s)','FontSize',10);
%ylabel('Adaptive law','FontSize',10);
legend('$\hat{n}_{5}$','$\hat{n}_{6}$','$\hat{n}_{7}$','$\hat{n}_{8}$','Interpreter', 'Latex','Location','best','FontName','Times New Roman','FontSize',10 );
set(gca,'FontName','Times New Roman','FontSize',10);

figure
plot(out.tout,out.adaptive_law(:,9),'b','LineWidth',1.0);
hold on
plot(out.tout,out.adaptive_law(:,10),'--g','LineWidth',1.0);
hold on
xlabel('time(s)','FontSize',10);
%ylabel('Adaptive law','FontSize',10);
legend('$\hat{n}_{9}$','$\hat{n}_{10}$','Interpreter', 'Latex','Location','best','FontName','Times New Roman','FontSize',10 );
set(gca,'FontName','Times New Roman','FontSize',10);


