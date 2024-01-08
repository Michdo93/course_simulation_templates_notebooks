#!/bin/bash


install_simulation_dependencies() {
    sudo apt update
    sudo apt install -y ros-humble-controller-manager
    sudo apt install -y ros-humble-ros2-control
    sudo apt install -y ros-humble-gazebo-ros*
    sudo apt install -y ros-humble-controller-manager
    sudo apt install -y ros-humble-hardware-interface
}


install_simulation_repo() {
    cd ~/ros2_ws/src
    git clone https://bitbucket.org/theconstructcore/gatekeeper_bot.git
    cd ~/ros2_ws
    rm -rf build/ install/ log/
    colcon build
    source install/setup.bash
}



# Call the function to execute the commands
install_simulation_dependencies
install_simulation_repo


