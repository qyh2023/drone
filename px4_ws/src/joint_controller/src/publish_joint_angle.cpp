#include "ros/ros.h"
#include <iostream>
#include <fstream>
#include "std_msgs/Float64.h"
#include "Tools/InitParam.hpp"

# define PI 3.141592653589793


int main(int argc, char *argv[])
{
    ros::init(argc, argv, "dynamixel_publisher");
    ros::NodeHandle n;

    ros::Publisher pub = n.advertise<std_msgs::Float64>("/dynamixel_goal_position", 10);
    ros::Rate loop_rate(500);

    while (ros::ok())
    {
	iniLoad("./src/joint_controller/src/publish_joint_angle.ini");
    double goal_position = iniGet<double>("goal_position", 0.0);
    ROS_INFO("%f",goal_position);
        std_msgs::Float64 goal_pos;
        goal_pos.data = goal_position;
        pub.publish(goal_pos);
        loop_rate.sleep();
    }
    return 0;
}
