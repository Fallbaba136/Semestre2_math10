figure(1)

n=10;

x=linspace(0, pi, n);
y=sin(x);

plot(x,y);

title('f(x) = sin(x)')
xlabel('x')
ylabel('sin(x)')
grid on

%Affichage de L0

k=1;

%Point d'interpolation
x = [0,1,2];

%intervalle [-1,3]
z=linspace(-1, 3, 100);

L=zeros(size(z));
for i=1:length(z)
  L(i)=base_lagrange_non_vec(z(i), x, k);
endfor

figure(2)

hold on;

plot(z,L);

%affichage droite y=0
plot(z, zeros(size(z)));

legend({'y=L0(x)'; 'y=0'});


%les abscisses des points d'intersections de L0 sont :
% x = 1 et x = 2
%Oui les valeurs sont coherentes avec la definition de L0 car L0(x) s'annule
%pour tout les autres sauf x0


L1 = base_lagrange(z,x,2);
L2 = base_lagrange(z,x,3);

figure(3)
hold on

plot(z,L1)
plot(z,L2,'o')
plot(z,zeros(size(z)))

legend({'y=L1(x)','y=L2(x)','y=0'})
xlabel('x')
ylabel('y')

%les abscisses des points d'intersections de L0 sont :
% Pour L1: x=0 et x=2
%pour L2:  x=0 et x=1

%Oui ces valeurs sont coherentes car chaque polynome de Lagrange est nul sur tout
%les points sauf le sien

z=linspace(0,pi,200);
exact = sin(z);

%deg 3 = 4 points
x1 = linspace(0,pi,4);
y1 = sin(x1);
p1 = pol_lagrange(z,y1,x1);

%deg 5 = 6points
x2=linspace(0,pi,6);
y2=sin(x2);
p2=pol_lagrange(z,y2,x2);


figure(4)

hold on;
plot(z,p1, 'linewidth', 3);
plot(z,p2, 'b', 'linestyle', 'none', 'marker', 'o', 'linewidth', 3);
plot(z, exact, 'r', 'linewidth', 3);
legend('deg 3', 'deg 5', 'exact')

%Enonce 8:

f = @(x) 1./(1+ x.^2);

a = -5; b = 5;

z=linspace(a,b,1000)
exact = f(z);

figure(5);
hold on;
plot(z, exact, 'linewidth', 2)

%liste des degres
N=[3, 4, 5, 10];

for k = 1:length(N)
  n=N(k);
  %neoud equi-repartie
  x=linspace(a,b,n+1);
  y=f(x);
  %interpolation
  p=pol_lagrange(z,y,x);
  plot(z, p, 'linewidth', 1.5)
end
legend('f', 'P3', 'P4', 'P5', 'P10')
xlabel('x');
ylabel('y');

title('Interpolation de 1/(1+x^2)')































