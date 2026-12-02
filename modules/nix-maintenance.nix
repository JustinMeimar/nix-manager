{ ... }:
{
  nix.gc = {
    automatic = true;
    dates = "daily";
    persistent = true;
    # without this, gc never removes old generations, only paths they don't reference
    options = "--delete-older-than 7d";
  };
  # Deduplicate identical store files weekly.
  nix.optimise = {
    automatic = true;
    dates = [ "weekly" ];
  };
}
