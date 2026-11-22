{ ... }:

{
  programs.firefox.policies.AIControls = {
    Default = {
      Value = "blocked";
      Locked = true;
    };
  };



}
