input = STDIN.read

lut = {}
input.split("\n").each do |x|
  c = lut[x] || 0
  c += 1
  lut[x] = c
end

p lut.sort_by { |_, v| -v }.take(3).map { |p| p[0].to_i }.reduce(&:*)
