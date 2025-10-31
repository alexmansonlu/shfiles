#!/bin/bash

# Ensure the script exits on error
set -e

# Source ROS 2 setup
source install/setup.bash

# Start the MAVLink interface node in the background with parameters
echo "Starting mavlink interface..."
ros2 run mavlink_interface mavlink_interface_node \
  --ros-args \
  -p system_id:=255 \
  -p component_id:=190 \
  -p always_send_heartbeats:=true \
  -p imu_topic_freq:=200 \
  -p gps_topic_freq:=20 \
  -p gps_status_topic_freq:=2 &

# Capture the process ID (PID) of the node
MAVLINK_PID=$!

# Wait for the node to start up (adjust time if needed)
echo "Waiting for mavlink_interface_node to initialize..."
sleep 4

# Configure the lifecycle node
echo "Configuring /mavlink_interface..."
ros2 lifecycle set /mavlink_interface configure

# Wait for the configure step to complete
sleep 4

# Activate the lifecycle node
echo "Activating /mavlink_interface..."
ros2 lifecycle set /mavlink_interface activate

echo "MAVLink interface is now active."

# Wait for the MAVLink interface node to finish
wait $MAVLINK_PID
