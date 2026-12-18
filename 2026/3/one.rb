input = STDIN.read.strip.split("\r\n")

def count_squares(input)
  input.map.with_index do |row, row_idx|
    # Collect index of every # character
    idxs = row.each_index.select { |i| row[i] == '#' }
    # Forward looking, for each idx, find the distance to every subsequent #
    ds_idx = idxs.map.with_index { |j, i| idxs[i+1..].map { |k| k -j } }

    idxs.zip(ds_idx).sum do |i, ds|
      ds.count do |d|
        # We know that tl is i, tr is i + d, and they're '#', so look for other corners
        # OOB array lookups are nil, so logic still holds
        bl = input.dig(row_idx + d, i)
        br = input.dig(row_idx + d, i + d)

        bl == '#' && br == '#'
      end
    end
  end.sum
end

p count_squares input.map(&:chars)
