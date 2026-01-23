
eConst= 9E+9; %Set up electric constant 

numParticles = input('Number of particles: '); %gets number of particles that will be effecting the electric field

obsPoint = input('Enter the observation point coordinates as [x, y, z]: '); %determines the location of the electric field

particles = zeros(numParticles, 3); %sets up an n X 3 matrix that will store locations of each particle. 

charges= zeros(numParticles,1); %sets up an n X 1 matrix that will store the charge of each particle

R=zeros(numParticles,3 );     % creates an n X 3 matrix that will store the the vector from the particle to the observation point
 
magnitude= zeros(numParticles,1); % creates an n x 1 matrix that stores the magnitutdes

rHat = zeros(numParticles,3); % create  an n x 3 matrix that holds the unit vector from the source of the charge to the observation point

eField=zeros(numParticles,3); % creates ann n x 3 matrix that will hold the electric field created by each source

for i = 1:numParticles

    particles(i, :) = input(['Enter coordinates for particle ' num2str(i) ' as [x, y, z]: ']);
    
    charges(i) = input(['Enter charge for particle ' num2str(i) ': ']);
    
    R(i, :) = obsPoint-particles(i,:); % Calculate the position vector from observation point to particle
    
    magnitude(i)=norm(R(i,:));
    rHat(i, :)=R(i,:)./magnitude(i);
    
    eField(i, :) = (eConst * charges(i) / magnitude(i)^2) * rHat(i, :); % Calculate electric field contribution from each particle

end

E_Total = sum(eField, 1);

fprintf('The electric field at the observation point is[%.2E, %.2E, %.2E]\n', E_Total);

particles;