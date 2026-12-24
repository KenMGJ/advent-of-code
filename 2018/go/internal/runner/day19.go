package runner

import (
	"fmt"

	"github.com/KenMGJ/advent-of-code-2018/internal/device"
)

const DAY_19_REGISTER_COUNT = 6

func (r *Runner) Day19Part1(lines []string) {
	ip, pgrm := device.ParseDeviceSource(lines)

	d := device.NewDeviceInstPtr(DAY_19_REGISTER_COUNT, ip, pgrm)
	d.Run()

	fmt.Println(d.R[0])
}

func (r *Runner) Day19Part2(lines []string) {
	ip, pgrm := device.ParseDeviceSource(lines)

	d := device.NewDeviceInstPtr(DAY_19_REGISTER_COUNT, ip, pgrm)
	d.R[0] = 1
	d.Run()

	fmt.Println(d.R[0])
}
