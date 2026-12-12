# AIRCONTROL — Air Traffic Control Simulator in MATLAB

AIRCONTROL models arrivals and departures at a single-runway airport. From the MATLAB Command Window, you can generate aircraft, advance traffic one minute at a time, declare an emergency and see which aircraft gets the runway next. A radar display shows the traffic around the airport.

We built AIRCONTROL as a three-person Programming I project in the Aerospace Engineering degree at Universidad Carlos III de Madrid (2026–27).

## Run the simulator

1. Download or clone the repository.
2. In MATLAB, open the folder containing `main.m` and the other 11 `.m` files.
3. Enter `main` in the Command Window.

For a first run, choose **1** and generate **5** aircraft. Choose **4** to see their initial positions. After the radar sweep finishes, choose **2** to advance one minute, then **4** again to compare positions. Each sweep shows a snapshot. Aircraft move when you advance the simulation.

## Controls

| Option | Action |
| --- | --- |
| 1 | Generate 1–10 random aircraft. |
| 2 | Advance one minute and display the updated aircraft list. |
| 3 | Declare an emergency by entering an aircraft ID. |
| 4 | Open the radar with aircraft IDs, an animated sweep and range rings every 10 km out to 50 km. |
| 5 | View statistics, including completed landings, departures and separation warnings. |
| 6 | Inspect aircraft details and runway status. |
| 0 | Print the final statistics and exit. |

## How a simulation step works

Each minute, `main.m` updates aircraft positions, updates the landing queue, processes the runway and checks aircraft separation, in that order. The modules share a MATLAB structure that stores aircraft, runway occupancy, warning records and statistics.

- **Runway scheduling.** When the runway becomes free, queued emergency arrivals have first priority, followed by other queued arrivals, then departures. Among arrivals of equal priority, the aircraft closest to the airport goes first. A landing occupies the runway for three simulated minutes and a takeoff for two.
- **Separation warnings.** The simulator checks pairs of active aircraft. It logs a warning when a pair is both less than 5 km apart horizontally and less than 300 m apart vertically. These are thresholds for the classroom model. A pair that stays inside both limits can trigger a warning on successive minutes.

## Team contributions

| Contributor | Work |
| --- | --- |
| Manuel Valiño Suárez | Coordinated the project and integrated the simulation modules in `main.m`. Built the command menu, radar visualization, aircraft display and statistics view. |
| Tudor Varvari | Built the simulation state, random aircraft generation, aircraft movement and input validation. |
| Irene Trasande | Implemented the landing queue, runway scheduling and aircraft separation checks. |

We used ChatGPT to help design the radar display in `plotRadar.m`.
