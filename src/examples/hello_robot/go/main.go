package main

import "github.com/UlteSoft/uwvm2-ros-sdk-v2/hello_robot/robot"

func main() {
    if robot.Profile() == 0 || robot.Version() == 0xffffffff { panic("Stretch version query denied") }
}
