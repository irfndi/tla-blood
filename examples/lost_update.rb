$shared = 0
$r1 = 0
$r2 = 0
$p1 = 0
$p2 = 0

def read1
  return if $p1 != 0
  $r1 = $shared
  $p1 = 1
end

def write1
  return if $p1 != 1
  $shared = $r1 + 1
  $p1 = 2
end

def read2
  return if $p2 != 0
  $r2 = $shared
  $p2 = 1
end

def write2
  return if $p2 != 1
  $shared = $r2 + 1
  $p2 = 2
end

def no_lost_update?
  ($p1 != 2) || ($p2 != 2) || ($shared == 2)
end
