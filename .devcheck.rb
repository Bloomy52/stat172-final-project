name "STAT 172 Final Project"
id "stat172final"

command "git"
file "rand.c"

environment "win" do
  command "cl"
end

environment "mac" do
  command "cc"
end

environment "linux" do
  command "gcc"
end