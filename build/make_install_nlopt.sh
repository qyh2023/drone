#!/bin/sh

DESTDIR=/home/ubuntu/docking_ws/build/nlopt_install make install

cp -r /home/ubuntu/docking_ws/build/nlopt_install//usr/local/* /home/ubuntu/docking_ws/build/devel/
