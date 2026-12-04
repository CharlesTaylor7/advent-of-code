const CURRENT = path self

export def input [] {
  $CURRENT
  | path dirname
  | path join "input.txt"
  | open $in
}

def nu-complete-part [] {
  [1 2]
}

def main [part: int@"nu-complete-part"] {
  input | match $part {
    1 => (part1)
    2 => (part2)
  }
}

export def part1 [] {
  split row "\n"
  | uniq --count
  | sort-by count --reverse
  | first 3
  | each { get value | into int }
  | math product 
  
} 

export def part2 [] {

  split row "\n"
  | uniq --count
  | sort-by count 
  | first 3
  | each { get value | into int }
  | math product 
}
