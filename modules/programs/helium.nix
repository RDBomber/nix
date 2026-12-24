{ inputs, ...}:
{
  environment.systemPackages = [inputs.helium.packages.x86_64-linux.default];
}
