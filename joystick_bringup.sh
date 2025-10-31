#!/bin/bash

# Ensure the script stops on errors
set -e

# Source ROS 2 setup
source install/setup.bash

# Launch the ROS 2 node
echo "Launching 8ch_simulator.launch.py..."
ros2 launch altivision_sitl_joystick 8ch_simulator.launch.py &
LAUNCH_PID=$!  # Capture the PID of the launch process
sleep 4  # Wait 2 seconds for the launch to start up (adjust if needed)

# Configure the joystick controller
echo "Configuring /joystick_controller..."
ros2 lifecycle set /joystick_controller configure
sleep 4  # Wait 0.5 seconds for the node to enter configure state (adjust if needed)

# Activate the joystick controller
echo "Activating /joystick_controller..."
ros2 lifecycle set /joystick_controller activate
sleep 4  # Wait 0.5 seconds for activation (adjust if needed)

# Optional: Wait for the launch process to complete (if you want to monitor the launch logs)
wait $LAUNCH_PID
