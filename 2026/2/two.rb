input = STDIN.read.strip


def dist(src, dst)
  # puts "calling dist with #{src} and #{dst}"
  waypoints = "roygbv"
  rotated = waypoints.chars.rotate(waypoints.index(src))
  val = rotated.join.index(dst)
  val.zero? ? waypoints.length : val
end

def max(prog)
  src, *xs = prog
  # puts "calling max with #{prog}, finding max against src #{src}"
  vals = xs.map { |dst| dist(src, dst) }
  xs[vals.index(vals.max)]
end

def build(remaining, current = "r", output = "")
  # puts "calling build, on #{current} have #{remaining} left."
  return output if remaining.empty?
  # Hmm, may not be necessary
  return output + remaining if remaining.length == 1
  nxt = max([current, *remaining.chars])
  # puts "chose #{nxt}"
  remaining.slice!(remaining.index(nxt))
  build(remaining, nxt, output + nxt)
end

optimised = build(input)

optimised.prepend("r")

p optimised.chars.each_cons(2).reduce(0) { |acc, pair| acc + dist(*pair) }
