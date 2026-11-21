{ ... }:

{
  programs.firefox.policies.SearchEngines = {
    SearchEngines = {
      Default = "Ecosia";
      Add = [
        {
        Name = "Ecosia";
        URLTemplate = "https://www.ecosia.org/q={searchTerms}";
        IconURL = "https://www.ecosia.org/favicon.ico";
        Alias = "@ecosia";
        }
      ];
    };
  };






}
