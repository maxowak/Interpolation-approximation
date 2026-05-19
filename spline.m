function spline(path,nodes,pathName)
% path - matrix with 2 rows, 1st row is distance, 2nd row is altitude
% nodes - vector of nodes indices

XX = path(:,1);
YY = path(:,2);
x = XX(nodes);
y = YY(nodes);

% plot original path
plot(XX,YY, "Color",[0,1,0])
hold on

%plot interpolation nodes
scatter(x,y,10,"red","filled");
hold on

n = length(nodes)-1;
M = zeros(n);
v  = [];

% Sj(xj) = f(xj)
for j = 1:n
    M(j,4*(j-1)+1) = 1;
    v(end+1) = y(j);
end

% Sj(xj+1) = f(xj+1)
for j = 1:n
    h = x(j+1) - x(j);
    M(j+n,4*(j-1)+1) = 1;
    M(j+n,4*(j-1)+2) = h;
    M(j+n,4*(j-1)+3) = h^2;
    M(j+n,4*(j-1)+4) = h^3;
    v(end+1) = y(j+1);
end

% S'j-1(xj) = S'j(xj)
for j = 2:n
    h = x(j)-x(j-1);
    M(j-1+2*n,4*(j-1)+2) = -1;
    M(j-1+2*n,4*(j-2)+2) = 1;
    M(j-1+2*n,4*(j-2)+3) = 2*h;
    M(j-1+2*n,4*(j-2)+4) = 3*h^2;
    v(end+1) = 0;
end

% S''j-1(xj) = S''j(xj)
for j = 2:n
    h = x(j)-x(j-1);
    M(j-2+3*n,4*(j-1)+3) = -1;
    M(j-2+3*n,4*(j-2)+3) = 1;
    M(j-2+3*n,4*(j-2)+4) = 3*h;
    v(end+1) = 0;
end

% S''0(x0) = 0
M(4*n-1,3) = 1;
v(end+1) = 0;

% S''n-1(xn) = 0
M(4*n,4*n-1) = 1;
M(4*n,4*n) = 6*(x(n)-x(n-1));
v(end+1) = 0;

v = v';
S = M\v;
% S - rozwiazanie macierzy 4n x 4n, kolejne czworki to wspolczynniki
% kolejnych splajnow

for j = 1:n
    a = S(4*j-3);
    b = S(4*j-2);
    c = S(4*j-1);
    d = S(4*j);
    t  = linspace(x(j), x(j+1)); 
    for i = 1:100
        value(i) = a + b*(t(i)-x(j)) + c*(t(i)-x(j))^2 + d*(t(i)-x(j))^3;
    end
     
    plot(t,value, 'Color',[0,0,1])
    hold on
end

hold off

title(pathName + " splajny "+length(nodes)+" węzłów",Interpreter="none")
xlabel("Odległość[m]")
ylabel("Wysokość[m]")
legend("Trasa orginalna", "Węzły interpolacji", "Trasa przybliżona","Location", "eastoutside")

end