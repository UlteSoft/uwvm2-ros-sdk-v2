package main

import g "wros/robot_state/guest"

func main() {
	status := g.Connect(3985133563, 8192)
	for status == 11 {
		status = g.Connect(3985133563, 8192)
	}
	if status != 0 {
		panic("connect")
	}
	status = g.Poll()
	for status == 11 {
		status = g.Poll()
	}
	ok := status == 0 && g.Size() > 0 && g.ByteAt(0) == 87 && g.Read(0, 0, 0) == 2
	status = g.Disconnect()
	for status == 11 {
		status = g.Disconnect()
	}
	if !ok || status != 0 || g.Size() != 0 {
		panic("session")
	}
}
