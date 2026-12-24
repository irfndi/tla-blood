$count = 0

def increment
  return if $count >= 2
  $count += 1
end

def small?
  $count < 3
end
