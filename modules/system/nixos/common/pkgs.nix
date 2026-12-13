{ pkgs, ... }:
{
  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    neovim
    gnumake
    findutils

    # nix helper
    nh

    # disk
    duf # Disk Usage/Free Utility - a better 'df' alternative
    ncdu # analyzer your disk usage Interactively, via TUI(replacement of `du`)

    # networking
    mtr # A network diagnostic tool(traceroute)
    dnsutils # `dig` + `nslookup`
    doggo # DNS client for humans
    socat # replacement of openbsd-netcat
    nmap # A utility for network discovery and security auditing
    iperf3 # network performance test
    tcpdump # network sniffer
    ipcalc # it is a calculator for the IPv4/v6 addresses

    # security
    libargon2
    openssl

    # misc
    file
    which
    tealdeer # a very fast version of tldr
    hyperfine # command-line benchmarking tool

    # system call monitoring
    strace # system call monitoring
    ltrace # library call monitoring
    lsof # list open files

    # ebpf related tools
    # https://github.com/bpftrace/bpftrace
    bpftrace # powerful tracing tool
    bpftop # monitor BPF programs
    bpfmon # BPF based visual packet rate monitor

    # system monitoring
    sysstat
    iotop-c
    iftop
    nmon
    sysbench
    systemctl-tui

    psmisc # killall/pstree/prtstat/fuser/...
    lm_sensors # for `sensors` command
    ethtool
    pciutils # lspci
    usbutils # lsusb
    hdparm # for disk performance, command
    dmidecode # a tool that reads information about your system's hardware from the BIOS according to the SMBIOS/DMI standard
    parted
    udiskie
  ];

  # BCC - Tools for BPF-based Linux IO analysis, networking, monitoring, and more
  # https://github.com/iovisor/bcc
  programs.bcc.enable = true;

  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
  };

}
