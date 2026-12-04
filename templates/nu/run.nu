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

def part1 [] {
}

def part2 [] {
}
