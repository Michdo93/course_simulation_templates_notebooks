#!/bin/bash

mycobot_setup() {
    cd ~/ros2_ws/src
    git clone --depth 1 https://github.com/elephantrobotics/mycobot_ros2.git
    cd ~/ros2_ws
    colcon build
    source ~/ros2_ws/install/setup.bash
}

mycobot_python_api() {
    sudo pip install pymycobot
}

mycobot_ros2control_setup() {
    sudo apt update
    sudo apt install -y ros-humble-ros2-control
    sudo apt install -y ros-humble-ros2-controllers
    sudo apt install -y ros-humble-controller-manager ros-humble-controller-interface ros-humble-controller-manager-msgs
    sudo apt install -y ros-humble-hardware-interface
    sudo apt install -y ros-humble-gazebo-ros
    sudo apt install -y ros-humble-ros2-control
    sudo apt install -y ros-humble-control*
    #sudo apt upgrade -y 
}






# Call the function to execute the commands
#mycobot_setup
mycobot_python_api
mycobot_ros2control_setup
