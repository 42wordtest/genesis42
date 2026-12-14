{ writeShellApplication }:
writeShellApplication {
  name = "genesis-doctor";
  text = builtins.readFile ./doctor.sh;
}
