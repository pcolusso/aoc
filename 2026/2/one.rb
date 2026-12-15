input = STDIN.read.strip


def dist(src, dst)
  waypoints = "roygbv"
  rotated = waypoints.chars.rotate(waypoints.index(src))
  val = rotated.join.index(dst)
  val.zero? ? waypoints.length : val
end

input.prepend("r")

p input.chars.each_cons(2).reduce(0) { |acc, pair| acc + dist(*pair) }
