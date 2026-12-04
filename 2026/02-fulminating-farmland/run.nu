const CURRENT = path self

def input [file] {
  $CURRENT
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

const table = {
  'o': 1
  'y': 2
  'g': 3
  'b': 4
  'v': 5
  'r': 6
}

def wrap6 [] {
  if $in <= 0 { 
    ($in + 6)
  } else { 
    $in
  }
}

export def part1 [] {
  str trim
  | split chars 
  | prepend 'r'
  | each { |c| $table | get $c} 
  | window 2
  | each { ($in.1 - $in.0) | wrap6 }
  | math sum
}

export def part2 [] {
  str trim
  | split chars 
  | prepend 'r'
  | each { |c| $table | get $c } 
  | sort --reverse
  | window 2
  | each { ($in.1 - $in.0) | wrap6 }
  | math sum
}
