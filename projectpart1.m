%constants
distance_between_dots = 84e-6;              % diameter
q = -1.9e-10;           % droplet charge
V_x = 20;               % initial velocity
rho = 1000;             % density
D = 3e-3;               %distance between capacitor plates
L1 = 0.5e-3;            %length of plate
L2 = 1.25e-2;           %distance from capacitor to paper
Res = 300;              % Resolution (dots per inch)

% Conversion Factors
INCH_TO_METER = 0.0254;
PAPER_HEIGHT_IN = 11;   

%drop mass
m = rho * (4/3) * pi * (distance_between_dots/2)^3;

f = 100e3; %ejection frequency
t_droplet = 1/f; 
fprintf('Droplet mass: %.3e kg\n', m);
fprintf('frequency: %.0e Hz\n', f);
fprintf('\n');



total_distance = L1 + L2;

% Time to reach the center of the paper (time of flight)
time_to_paper = total_distance / V_x;

fprintf('time to reach paper:\n');
fprintf('%.4e s (%.1f ms)\n', time_to_paper, time_to_paper * 1000);
fprintf('\n');

PAPER_HEIGHT = PAPER_HEIGHT_IN * INCH_TO_METER;

% Total number of dots required to draw I
Number_of_drops = PAPER_HEIGHT_IN * Res;

%time it takes to draw
Time_to_draw = Number_of_drops / f;

%space between dots
distance_between_dots = 1 / Res * INCH_TO_METER;

fprintf('Time to draw I:\n');
fprintf('   I hieght: %.2f in (%.4f m)\n', PAPER_HEIGHT_IN, PAPER_HEIGHT);
fprintf('   total dots required: %.0f\n', Number_of_drops);
fprintf('   Drawing Time: %.4f s\n', Time_to_draw);
fprintf('\n');

%part 3 unfinished
