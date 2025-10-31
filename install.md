git clone -b bohao_dev https://github.com/Altivision/source_manager.git
git clone -b alex_dev https://github.com/Altivision/navx.git
git clone -b alex_dev https://github.com/Altivision/mqtt_uav_gcs_interface.git
git clone -b bohao_dev https://github.com/Altivision/XVoyager.git
git clone -b alex_dev https://github.com/Altivision/deciXion.git
git clone https://github.com/Altivision/zherver.git


source /home/alexmanson/xiontech/interface_ws/install/setup.bash
colcon build




# mqtt and decixion
mosquitto -c ./config/mosquitto.conf

source install/setup.bash 
ros2 launch mqtt_uav_gcs_interface decixion_gcs.launch.py

source install/setup.bash 
ros2 launch decixion decixion.launch.py

# navx related all element
# zherver
./shfiles/zherver_bringup.sh

# navx
source install/setup.bash 
ros2 launch navx_planner trajectory_planner_fsm.launch.py

# traj control bridge
source install/setup.bash 
ros2 run navx_traj_control_bridge traj_control_bridge

source install/setup.bash 
ros2 run navx_traj_control_bridge fake_traj_generator


# positioning
source install/setup.bash 
ros2 run odom_generator odom_generator_node

source install/setup.bash 
ros2 run source_manager source_manager_node
