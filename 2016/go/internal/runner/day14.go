package runner

import (
	"crypto/md5"
	"fmt"
	"io"
)

func (r *Runner) Day14Part1(lines []string) {
	salt := lines[0]
	runForSalt(salt)
}

func runForSalt(salt string) {
	count := 0
	found := false

	for i := 0; !found; i++ {
		hash := keyToHash(salt, i, false)

		c1, o1 := hashToTripleMap[hash]
		if o1 {
			for j := i + 1; j < i+1000; j++ {
				h2 := keyToHash(salt, j, false)

				c2, o2 := hashToQuintMap[h2]
				if o2 && c1 == c2 {
					count++
					if count == 64 {
						fmt.Println(i)
						found = true
						break
					}
				}
			}
		}
	}
}

func (r *Runner) Day14Part2(lines []string) {
	salt := lines[0]
	count := 0
	found := false

	keyToHashCache = map[string]string{}
	hashToTripleMap = map[string]string{}
	hashToQuintMap = map[string]string{}

	for i := 0; !found; i++ {
		hash := keyToHash(salt, i, true)

		c1, o1 := hashToTripleMap[hash]
		if o1 {
			for j := i + 1; j < i+1000; j++ {
				h2 := keyToHash(salt, j, true)

				c2, o2 := hashToQuintMap[h2]
				if o2 && c1 == c2 {
					count++
					fmt.Printf("%d %d\n", count, i)
					if count == 64 {
						fmt.Println(i)
						found = true
						break
					}
				}
			}
		}
	}
}

var stretchKeyCache = map[string]string{}
var hashCache = map[string]string{}

func stretchKey(hash string) string {
	c, ok := stretchKeyCache[hash]
	if ok {
		return c
	}

	for i := 0; i < 2016; i++ {
		h1, ok := hashCache[hash]
		if ok {
			hash = h1
		} else {
			h := md5.New()
			io.WriteString(h, hash)
			hash = fmt.Sprintf("%x", h.Sum(nil))
		}
	}
	return hash
}

var keyToHashCache = map[string]string{}
var hashToTripleMap = map[string]string{}
var hashToQuintMap = map[string]string{}

func keyToHash(key string, idx int, strech bool) string {

	maybeKey := fmt.Sprintf("%s%d", key, idx)
	hash, ok := keyToHashCache[maybeKey]
	if ok {
		return hash
	}

	if strech {
		maybeKey = stretchKey(maybeKey)
	}

	h := md5.New()
	io.WriteString(h, maybeKey)
	hash = fmt.Sprintf("%x", h.Sum(nil))
	keyToHashCache[maybeKey] = hash

	triple := findTriple(hash)
	if triple != "" {
		hashToTripleMap[hash] = triple
	}

	quint := findQuint(hash)
	if quint != "" {
		hashToQuintMap[hash] = quint
	}

	return hash
}

func findTriple(hash string) string {

	for i := 0; i < len(hash)-2; i++ {
		if hash[i] == hash[i+1] && hash[i] == hash[i+2] {
			return string(hash[i])
		}
	}

	return ""
}

func findQuint(hash string) string {

	for i := 0; i < len(hash)-4; i++ {
		if hash[i] == hash[i+1] && hash[i] == hash[i+2] && hash[i] == hash[i+3] && hash[i] == hash[i+4] {
			return string(hash[i])
		}
	}

	return ""
}
