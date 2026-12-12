
% Main assembly. Run this run this!!!!
clc;
clear;
close all;

fprintf('===========================================================\n');
fprintf('\n             AIR TRAFFIC CONTROL SIMULATOR        \n');
fprintf('\n===========================================================\n');
fprintf('              Manuel V. Tudor V. Irene T.\n');
fprintf('\n===========================================================\n');

% Initialize simulation. 
simulation = initializeSimulation();
running = true; % For exit case

% Main simulation loop.
while running

    displayMenu(); % Display User Interface.

    % Option selection validation.
    option = validateInput('\nSELECT OPTION (0-6): ', 0, 6);

    switch option

        case 1
            % Generate aircraft function.
            numberOfAircraft = validateInput( ...
                'How many random aircraft should be generated (1-10)? ', 1, 10);

            simulation = generateAircraft(simulation, numberOfAircraft);

        case 2
            % Advance the simulation by one simulated minute.
            simulation = updateAircraft(simulation);
            simulation = manageLandingQueue(simulation);
            simulation = manageRunway(simulation);
            simulation = detectCollisions(simulation);

            simulation.currentTime = simulation.currentTime + ...
                simulation.timeStep;

            fprintf('\nSimulation advanced to minute %.0f.\n', ...
                simulation.currentTime);

            displayAircraft(simulation);

        case 3
            % Declare an aircraft emergency.
            displayAircraft(simulation);

            if isempty(simulation.aircraft) % Check whether the array is empty.

                fprintf('There are no aircraft to declare an emergency for.\n');

            else

                aircraftID = input('Enter the aircraft ID: ', 's');
                foundAircraft = false;

                for k = 1:length(simulation.aircraft)

                    if strcmpi(strtrim(aircraftID), ... % Compare two strings without case sensitivity.
                            simulation.aircraft(k).ID)

                        foundAircraft = true;

                        if simulation.aircraft(k).emergency

                            fprintf('%s already has an emergency declared.\n', ...
                                aircraftID);

                        else

                            simulation.aircraft(k).emergency = true;

                            simulation.statistics.emergencies = ...
                                simulation.statistics.emergencies + 1;

                            fprintf('Emergency declared for %s.\n', ...
                                aircraftID);

                        end

                        break;

                    end

                end

                if ~foundAircraft
                    fprintf('Aircraft ID not found. Check the ID and try again.\n');
                end

            end

        case 4
            % Display the radar.
            fprintf("Please wait until the radar completes a full loop.\n")
            plotRadar(simulation);

        case 5
            % Display simulation statistics.
            generateStatistics(simulation);

        case 6
            % Display aircraft information.
            displayAircraft(simulation);

        case 0
            % Exit simulation.
            running = false;

            fprintf('\n=============== Ending simulation ===============\n');

            generateStatistics(simulation);

            fprintf('======= Thank you for using AIRCONTROL. ======\n');

    end

end
