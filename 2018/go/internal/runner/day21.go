package runner

import (
	"fmt"

	"github.com/KenMGJ/advent-of-code-2018/internal/device"
)

const DAY_21_REGISTER_COUNT = 6

func (r *Runner) Day21Part1(lines []string) {
	ip, pgrm := device.ParseDeviceSource(lines)
	fmt.Println(ip)
	fmt.Println(pgrm)
}

func (r *Runner) Day21Part2(lines []string) {
}
