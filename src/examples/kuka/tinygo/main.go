package main

import "github.com/UlteSoft/uwvm2-ros-sdk-v2/kuka/robot"

func main() {
    if robot.Profile() == 0 || robot.Version() == 0xffffffff { panic("Kuka version query denied") }
}
