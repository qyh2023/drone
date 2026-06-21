#include <ros/ros.h>

#include <iostream>
#include <my_vicon/math_utils.h>
#include <geometry_msgs/TransformStamped.h>

Eigen::Vector3d pos_drone_mocap; 

void optitrack_cb(const geometry_msgs::TransformStamped::ConstPtr& msg)
{
    cout<<"here!!--------------------------------"<<endl;}

int main(int argc, char **argv)
{
    ros::init(argc, argv, "test_node");
    ros::NodeHandle nh("~");
    ros::Subscriber optitrack_sub = nh.subscribe<geometry_msgs::TransformStamped>("/vicon/testUAV/testUAV", 10, optitrack_cb);
    ros::Rate rate(50.0);

while(ros::ok())
    {
        //回调一次 更新传感器状态
        ros::spinOnce();
        rate.sleep();
    }
}