#include<dynamixel_workbench_toolbox/dynamixel_workbench.h>
#include<ros/ros.h>
#include<iostream> 
#include <fstream>
#include "std_msgs/Float64.h"
#include "std_msgs/Float32MultiArray.h"
#include "std_msgs/Float64MultiArray.h"
#include "Tools/UavMath.hpp"
#include "Tools/InitParam.hpp"

#define DEVICENAME "/dev/serial/by-id/usb-FTDI_FT232R_USB_UART_A105IOD4-if00-port0"
#define BAUDRATE 3000000

#define min_position 90.0
#define max_position 138.0
// 90 degree: smallest, correspond to 1024
// 120 degree: middle, correspond to 1365.33
bool print_flag = true;

double goal_position = 138;
double goal_position_raw = 138;
double goal_position_raw_pre = 138;
int32_t dxl_goal_position = 1024;
int32_t dxl_position_offset = 0;     


int main(int argc, char* argv [])
{
    ros::init(argc, argv, "dynamixel_read_write");
    ros::NodeHandle nh;
    //ros::Subscriber sub_goal_position = nh.subscribe("/dynamixel_goal_position", 1, set_goal_position);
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
    bool ready_flag = false;
    int32_t dxl_present_current = 0;

    float delta_theta = 0;
    float delta_theta_d = 0;
    float delta_theta_dd = 0;

    iniLoad("/home/ubuntu/uav/src/joint_controller/src/impedance_control.ini");
    float m = iniGet<float>("m", 0.0);
    float b = iniGet<float>("b", 0.0);
    float k = iniGet<float>("k", 0.0);
    float torque_base = iniGet<float>("torque_base", -1.2);
    float motor_max_torque = iniGet<float>("motor_max_torque", 10.6);
    float motor_max_current = iniGet<float>("motor_max_current", 4400);
    float index = motor_max_torque / motor_max_current;
    float dt = 0.02;

    std::ofstream outFile;
    outFile.open("/home/ubuntu/uav/record/trajectory.csv");
    std::cout << "torque_base: " << torque_base << std::endl;
    int step = 0;

    while(ros::ok())
    {
        if (step <= 100) {
             // Read position, velocity and current
            dxl_wb.getRadian(1, &dxl_present_position);
        present_position = rad2deg(dxl_present_position);
        dxl_wb.itemRead(1, "Present_Velocity", &dxl_present_velocity);
        present_velocity = dxl_wb.convertValue2Velocity(1, dxl_present_velocity);
        dxl_wb.itemRead(1, "Present_Current", &dxl_present_current);
        present_current = dxl_wb.convertValue2Current(1, dxl_present_current);
        ready_flag = true;
        outFile << present_position << "," << present_velocity << "," << present_current*index << "," << goal_position << std::endl;
        }
        else {
        /*iniLoad("/home/ubuntu/uav/src/joint_controller/src/impedance_control.ini");
        goal_position_raw = iniGet<float>("goal_position", 138);
        if (goal_position_raw != goal_position_raw_pre) {
            goal_position = goal_position_raw;
        }*/
        if (step == 101) goal_position = 90;

        float fe = 0;
        //fe = present_current*index - torque_base;
        //if (fe > 0.5) fe = 0;
        //ROS_INFO("fe: %f, dd: %f, d: %f, delta_theta: %f", fe, delta_theta_dd, delta_theta_d, delta_theta);

        delta_theta_dd = (-b*delta_theta_d - k*delta_theta - fe) / m;
        delta_theta_d = delta_theta_d + dt * delta_theta_dd;
        //ROS_INFO("delta_theta_d: %f, %f, %f, %f", delta_theta_d, dt * delta_theta_dd, dt, delta_theta_dd);
        delta_theta = delta_theta + delta_theta_d * dt;
        goal_position = goal_position + delta_theta;

        goal_position = _constrain(goal_position, min_position, max_position);
        dxl_goal_position = round(goal_position*1024/90) + dxl_position_offset;

        // Write position value
        dxl_wb.itemWrite(1, "Goal_Position", dxl_goal_position);
        // Read position, velocity and current
        dxl_wb.getRadian(1, &dxl_present_position);
        present_position = rad2deg(dxl_present_position);
        dxl_wb.itemRead(1, "Present_Velocity", &dxl_present_velocity);
        present_velocity = dxl_wb.convertValue2Velocity(1, dxl_present_velocity);
        dxl_wb.itemRead(1, "Present_Current", &dxl_present_current);
        present_current = dxl_wb.convertValue2Current(1, dxl_present_current);
        ready_flag = true;

        if(print_flag) 
            ROS_INFO("position: %f deg, velocity: %f rpm, current: %f mA", present_position, present_velocity, present_current);

        std_msgs::Float32MultiArray motor_state;
        motor_state.data.push_back(present_position);
        motor_state.data.push_back(present_velocity);
        motor_state.data.push_back(present_current);
        pub_current_state.publish(motor_state);

        outFile << present_position << "," << present_velocity << "," << present_current*index << "," << goal_position << std::endl;
        }
        ++step;
        ros::spinOnce();
        loop_rate.sleep();
    }

    return 0;
}