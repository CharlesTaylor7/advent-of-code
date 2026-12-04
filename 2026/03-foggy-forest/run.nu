const current = path self

def input [file: string ] {
  $current
  | path dirname
  | path join $file 
  | open $in
}

def nu-complete-part [] {
  [1 2]
}

def main [part: int@"nu-complete-part", --file="input.txt"] {
  input $file | match $part {
    1 => (part1)
    2 => (part2)
  }
}

# start at (0,0) and try squares of increasing size 
def part1 [] {
  let map = $in 
    | str trim
    | split row "\n" 
    | collect
  let is_hit = { |i, j| $map | get $j | str substring $i..$i | $in == '#' }
  let b = $map | length | $in - 1 

  mut count = 0
  for j in 0..$b {
    for i in 0..$b {
      let d = [$i $j] | math max 
      if $b > $d {
        for n in 1..($b - $d) {
          let is_square = (do $is_hit $i $j) and (do $is_hit ($i + $n) $j) and (do $is_hit $i ($j + $n)) and (do $is_hit ($i + $n) ($j + $n))
          if $is_square {
            $count += 1
          }
        }
      } 
    }
  }
  $count
}

# start at (0,0) and try squares of increasing size 
def part2 [] {
}
