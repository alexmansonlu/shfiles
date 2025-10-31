#!/bin/bash

# Ensure the script exits on error
set -e

# Source ROS 2 setup
source install/setup.bash

# Start the MAVLink interface node in the background
echo "Starting Zherver..."
ros2 launch zherver zherver_ctrlmode1.launch.py  &

# Capture the process ID (PID) of the node
ZHERVER_PID=$!

# Wait for the node to start up (adjust time if needed)
echo "Waiting for Zherver to initialize..."
sleep 4

# Configure the lifecycle node
echo "Configuring /zherver_fsm..."
ros2 lifecycle set /zherver_fsm configure

# Wait for the configure step to complete
sleep 4

# Activate the lifecycle node
echo "Activating /zherver_fsm..."
ros2 lifecycle set /zherver_fsm activate

echo "Zherver is now active."

# Wait for the MAVLink interface node to finish
wait $ZHERVER_PID
