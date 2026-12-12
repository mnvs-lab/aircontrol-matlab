% Display the ATC radar.
function plotRadar(simulation)
    close all;

    % Create a figure and configure the axes.
    figure;
    grid on; % Show the grid.
    axis equal; % Use the same scale on both axes.
    axis([-55 55 -55 55]);  % Set the x- and y-axis limits.

    % Add a title and axis labels.
    title('ATC RADAR');
    xlabel('X Position (km)');
    ylabel('Y Position (km)');

    hold on;  % Keep existing plots when adding new ones.
    
    aircraftX = [simulation.aircraft.x];
    aircraftY = [simulation.aircraft.y];
    

    % Calculate the coordinates of the outer circle.
    theta = linspace(0, 2*pi, 360); % Generate 360 evenly spaced angles from 0 to 2π.
    r = 50;
    x = r*cos(theta);
    y = r*sin(theta);

    % Animate the radar sweep.
    for angle = 0:8:352  
        cla;  % Clear the current axes.
      
        % Draw the concentric rings.
        for r = 10:10:50
            x = r*cos(theta);
            y = r*sin(theta);
            plot(x, y, 'g'); % Draw a green line.
        end

        % Draw the horizontal and vertical center lines.
        plot([-50 50], [0 0], 'g');
        plot([0 0], [-50 50], 'g');

        % Plot each aircraft and label with its ID.
        scatter(aircraftX, aircraftY, 50, 'g', 'filled');

        for i = 1:length(aircraftX)
            text(aircraftX(i), aircraftY(i), simulation.aircraft(i).ID);
        end

        % Calculate the beam endpoint using the angle in degrees.
        beamX = 50*cosd(angle);
        beamY = 50*sind(angle);

        % Draw the beam and refresh the display.
        plot([0 beamX], [0 beamY], 'g', 'LineWidth', 2);
        
        drawnow; % Update the figure immediately.
        pause(0.02); % Pause the program for 0.02 seconds.

        angle = angle + 4;
    end
end