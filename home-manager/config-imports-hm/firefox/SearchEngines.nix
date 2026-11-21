{ ... }:

{
  programs.firefox.policies = {
    SearchEngines = {
      Default = "Ecosia";
      Add = [
        {
        Name = "Ecosia";
        URLTemplate = "https://www.ecosia.org/search?method=index&q={searchTerms}";
        IconURL = "https://www.ecosia.org/favicon.ico";
        Alias = "@ecosia";
        }
      ];
    };
  };
}
