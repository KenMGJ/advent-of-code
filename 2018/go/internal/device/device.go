package device

import (
	"regexp"

	"github.com/KenMGJ/advent-of-code-2018/internal/util"
)

var Ops = [...]string{
	"addr", "addi", "mulr", "muli", "banr", "bani", "borr", "bori",
	"setr", "seti", "gtir", "gtri", "gtrr", "eqir", "eqri", "eqrr",
}

type OpAndArgs struct {
	Op int
	A  int
	B  int
	C  int
}

type OpNameAndArgs struct {
	OpName string
	A      int
	B      int
	C      int
}

type Device struct {
	Instr []OpNameAndArgs
	R     []int
	Ptr   int
}

func NewDeviceOpCodes(registerCount int, lines []OpAndArgs) *Device {

	opMap := make(map[int]string)
	opMap[0] = "eqri"
	opMap[1] = "bori"
	opMap[2] = "addi"
	opMap[3] = "bani"
	opMap[4] = "seti"
	opMap[5] = "eqrr"
	opMap[6] = "addr"
	opMap[7] = "gtri"
	opMap[8] = "borr"
	opMap[9] = "gtir"
	opMap[10] = "setr"
	opMap[11] = "eqir"
	opMap[12] = "mulr"
	opMap[13] = "muli"
	opMap[14] = "gtrr"
	opMap[15] = "banr"

	instr := []OpNameAndArgs{}
	for _, l := range lines {
		instr = append(instr, OpNameAndArgs{
			OpName: opMap[l.Op],
			A:      l.A,
			B:      l.B,
			C:      l.C,
		})
	}

	return NewDevice(registerCount, instr)
}

func NewDeviceInstPtr(registerCount, ptr int, instr []OpNameAndArgs) *Device {
	device := NewDevice(registerCount, instr)
	device.Ptr = ptr
	return device
}

func NewDevice(registerCount int, instr []OpNameAndArgs) *Device {
	r := make([]int, registerCount)
	return &Device{
		Instr: instr,
		Ptr:   -1,
		R:     r,
	}
}

func (d *Device) Run() {

	ptr := 0

	for ptr < len(d.Instr) {

		if d.Ptr != -1 {
			d.R[d.Ptr] = ptr
		}

		o := d.Instr[ptr]

		// fmt.Printf("ip=%d %v %v", ptr, d.R, o)
		d.Exec(o.OpName, o.A, o.B, o.C)
		// fmt.Printf("%v\n", d.R)

		if d.Ptr != -1 {
			ptr = d.R[d.Ptr]
		}

		ptr++
	}
}

func (d *Device) Exec(op string, a, b, c int) {
	switch op {
	case "addr":
		d.Addr(a, b, c)
	case "addi":
		d.Addi(a, b, c)
	case "mulr":
		d.Mulr(a, b, c)
	case "muli":
		d.Muli(a, b, c)
	case "banr":
		d.Banr(a, b, c)
	case "bani":
		d.Bani(a, b, c)
	case "borr":
		d.Borr(a, b, c)
	case "bori":
		d.Bori(a, b, c)
	case "setr":
		d.Setr(a, b, c)
	case "seti":
		d.Seti(a, b, c)
	case "gtir":
		d.Gtir(a, b, c)
	case "gtri":
		d.Gtri(a, b, c)
	case "gtrr":
		d.Gtrr(a, b, c)
	case "eqir":
		d.Eqir(a, b, c)
	case "eqri":
		d.Eqri(a, b, c)
	case "eqrr":
		d.Eqrr(a, b, c)
	}
}

func (d *Device) Addr(a, b, c int) {
	d.R[c] = d.R[a] + d.R[b]
}

func (d *Device) Addi(a, b, c int) {
	d.R[c] = d.R[a] + b
}

func (d *Device) Mulr(a, b, c int) {
	d.R[c] = d.R[a] * d.R[b]
}

func (d *Device) Muli(a, b, c int) {
	d.R[c] = d.R[a] * b
}

func (d *Device) Banr(a, b, c int) {
	d.R[c] = d.R[a] & d.R[b]
}

func (d *Device) Bani(a, b, c int) {
	d.R[c] = d.R[a] & b
}

func (d *Device) Borr(a, b, c int) {
	d.R[c] = d.R[a] | d.R[b]
}

func (d *Device) Bori(a, b, c int) {
	d.R[c] = d.R[a] | b
}

func (d *Device) Setr(a, b, c int) {
	d.R[c] = d.R[a]
}

func (d *Device) Seti(a, b, c int) {
	d.R[c] = a
}

func (d *Device) Gtir(a, b, c int) {
	if a > d.R[b] {
		d.R[c] = 1
	} else {
		d.R[c] = 0
	}
}

func (d *Device) Gtri(a, b, c int) {
	if d.R[a] > b {
		d.R[c] = 1
	} else {
		d.R[c] = 0
	}
}

func (d *Device) Gtrr(a, b, c int) {
	if d.R[a] > d.R[b] {
		d.R[c] = 1
	} else {
		d.R[c] = 0
	}
}

func (d *Device) Eqir(a, b, c int) {
	if a == d.R[b] {
		d.R[c] = 1
	} else {
		d.R[c] = 0
	}
}

func (d *Device) Eqri(a, b, c int) {
	if d.R[a] == b {
		d.R[c] = 1
	} else {
		d.R[c] = 0
	}
}

func (d *Device) Eqrr(a, b, c int) {
	if d.R[a] == d.R[b] {
		d.R[c] = 1
	} else {
		d.R[c] = 0
	}
}

func ParseDeviceSource(lines []string) (int, []OpNameAndArgs) {

	ipMatcher := regexp.MustCompile(`^#ip (\d)$`)
	instMatcher := regexp.MustCompile(`^(.*) (\d+) (\d+) (\d+)`)

	ip := 0
	pgrm := []OpNameAndArgs{}

	for _, l := range lines {
		matches := ipMatcher.FindStringSubmatch(l)
		if len(matches) == 2 {
			ip = util.MustConvertDecimalStringToInt(matches[1])
			continue
		}

		matches = instMatcher.FindStringSubmatch(l)
		if len(matches) == 5 {

			a := util.MustConvertDecimalStringToInt(matches[2])
			b := util.MustConvertDecimalStringToInt(matches[3])
			c := util.MustConvertDecimalStringToInt(matches[4])

			pgrm = append(pgrm, OpNameAndArgs{
				OpName: matches[1],
				A:      a,
				B:      b,
				C:      c,
			})
		}
	}

	return ip, pgrm
}
