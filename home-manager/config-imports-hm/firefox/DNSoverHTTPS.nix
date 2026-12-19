{ ... }:

{
  programs.firefox.policies.DNSOverHTTPS = {
    Enabled = true;
    ProviderURL = "https://dns.quad9.net/dns-query";
    Locked = true;
    Fallback = false;
  };

}
