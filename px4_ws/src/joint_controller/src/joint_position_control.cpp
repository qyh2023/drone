#include <dynamixel_workbench_toolbox/dynamixel_workbench.h>
#include <ros/ros.h>
#include <iostream> 
#include <fstream>
#include "std_msgs/Float64.h"
#include "std_msgs/Float32MultiArray.h"
#include "std_msgs/Float64MultiArray.h"
#include "Tools/UavMath.hpp"

//#define DEVICENAME "/dev/serial/by-id/usb-FTDI_FT232R_USB_UART_A105ILV2-if00-port0"
// devicename modified by lanny
#define DEVICENAME "/dev/serial/by-id/usb-FTDI_FT232R_USB_UART_A105IOWN-if00-port0"

// baudrate modified by lanny
#define BAUDRATE 57600

#define min_position 100.0
#define max_position 140.0
// 90 degree: smallest, correspond to 1024
// 120 degree: middle, correspond to 1365.33
// 138 degree: middle, correspond to 1570.13
bool print_flag = true;

double goal_position = 0;
int32_t dxl_goal_position = 1590;
int32_t dxl_position_offset = 0;     


void set_goal_position(const std_msgs::Float64::ConstPtr& msg)
{   
    // check recieving msg
    goal_position = msg->data;  // goal_position is described in degree, whose range is -90~90
    ROS_INFO("raw data:%f",goal_position);
    
    // Transform into goal position command
    goal_position = _constrain(goal_position, min_position, max_position);  // Prevent overflow when transformed into uint16_t type
    double dxl_goal_position_ = round(goal_position*1024/90) + dxl_position_offset;

    ROS_INFO("input data:%f",dxl_goal_position_);

    if (dxl_goal_position != dxl_goal_position_)
    {
      dxl_goal_position = dxl_goal_position_;
      ROS_INFO("new target");
      ROS_INFO("Recieve position: %lf", goal_position);
    }
}


int main(int argc, char* argv [])
{
    ros::init(argc, argv, "dynamixel_read_write");
    ros::NodeHandle nh;
    ros::Subscriber sub_goal_position = nh.subscribe("/dynamixel_goal_position", 1, set_goal_position);
    ros::Publisher pub_current_state = nh.advertise<std_msgs::Float32MultiArray>("/dynamixel_current_state", 10);
    ros::Rate loop_rate(50);

    DynamixelWorkbench dxl_wb; 
    bool ifinitserial0 = dxl_wb.init(DEVICENAME, BAUDRATE);
    if (ifinitserial0==true)
    {
        dxl_wb.begin(DEVICENAME, BAUDRATE);
        ROS_INFO("Succeeded to open the main motor port!");
    }

    dxl_wb.reset(1);
    dxl_wb.ping(1);
    dxl_wb.ledOff(1);
    dxl_wb.torqueOff(1);
    dxl_wb.setPositionControlMode(1);
    dxl_wb.torqueOn(1);

    float present_position = 0.0;
    float dxl_present_position = 0;
    float present_velocity = 0.0;
    int32_t dxl_present_velocity = 0;
    float present_current = 0.0;
    int32_t dxl_present_current = 0;
    double index = 10.6 / 4400;

    //std::ofstream outFile;
    //outFile.open("/home/ubuntu/uav/record/trajectory.csv");

    while(ros::ok())
    {
        // Write position value
        dxl_wb.itemWrite(1, "Goal_Position", dxl_goal_position);
        // Read position, velocity and current
        dxl_wb.getRadian(1, &dxl_present_position);
        present_position = rad2deg(dxl_present_position);
        dxl_wb.itemRead(1, "Present_Velocity", &dxl_present_velocity);
        present_velocity = dxl_wb.convertValue2Velocity(1, dxl_present_velocity);
        dxl_wb.itemRead(1, "Present_Current", &dxl_present_current);
        present_current = dxl_wb.convertValue2Current(1, dxl_present_current);

        if(print_flag) 
           ROS_INFO("position: %f deg, velocity: %f rpm, current: %f mA", present_position, present_velocity, present_current);

        std_msgs::Float32MultiArray motor_state;
        motor_state.data.push_back(present_position);
        motor_state.data.push_back(present_velocity);
        motor_state.data.push_back(present_current);
        pub_current_state.publish(motor_state);

        //outFile << double(present_position) << "," << double(present_velocity) << "," << double(present_current*index) << std::endl;
        
        ros::spinOnce();
        loop_rate.sleep();
    }

    return 0;
}