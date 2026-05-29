sudo apt update && 
rm -rf hsrb_launch/hsrb_robot_launch &&
rm -rf hsrb_simulator/hsrb_rviz_simulator &&
rm -rf tmc_drivers/tmc_pgr_camera &&
rosdep update && 
rosdep install --from-paths . -y --ignore-src