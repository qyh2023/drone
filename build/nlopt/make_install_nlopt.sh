#!/bin/sh

DESTDIR=/home/ubuntu/docking_ws/build/nlopt/nlopt_install make install

cp -r /home/ubuntu/docking_ws/build/nlopt/nlopt_install//home/ubuntu/docking_ws/install/* /home/ubuntu/docking_ws/devel/.private/nlopt/
