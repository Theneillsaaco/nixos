{
  boot.kernelParams = [
    "slab_nomerge"
    "init_on_alloc=1"
    "randomize_kstack_offset=on"
    "vsyscall=none"
  ];
  
  boot.blacklistedKernelModules = [
    "dccp" "sctp" "rds" "tipc" "ax25" "netrom" "rose"
    "appletalk" "atm" "decnet" "econet" "ipx" "n-hdlc" "x25"
    "p8022" "p8023" "psnap"

    # Old file extention
    "cramfs" "freevxfs" "jffs2" "hfs" "hfsplus"
    "adfs" "affs" "befs" "bfs" "efs" "exofs" "gfs2" "hpfs" "jfs"
    "minix" "nilfs2" "omfs" "qnx4" "qnx6" "sysv"

    # FireWire (DMA) 
    "firewire-core" "pcspkr" "snd_pcsp"
  ];
  
  boot.kernel.sysctl = {
    "kernel.kptr_restrict" = 1;
    "kernel.dmesg_restrict" = 1;
    "net.core.bpf_jit_harden" = 1;
    "kernel.unprivileged_bpf_disabled" = 1;

    "kernel.kexec_load_disabled" = 1;
    "dev.tty.ldisc_autoload" = 0;
    "dev.tty.legacy_tiocsti" = 0;

    "fs.protected_fifos" = 2;
    "fs.protected_regular" = 2;
    "fs.suid_dumpable" = 0;
    
    "net.ipv4.conf.all.secure_redirects" = 0;
    "net.ipv4.conf.default.secure_redirects" = 0;
    "net.ipv4.icmp_echo_ignore_broadcasts" = 1;
    "net.ipv4.icmp_ignore_bogus_error_responses" = 1;

    "net.ipv4.conf.all.accept_redirects" = 0;
    "net.ipv4.conf.default.accept_redirects" = 0;
    "net.ipv6.conf.all.accept_redirects" = 0;
    "net.ipv6.conf.default.accept_redirects" = 0;
    "net.ipv4.conf.all.send_redirects" = 0;
    "net.ipv4.conf.default.send_redirects" = 0;
    "net.ipv4.conf.all.accept_source_route" = 0;
    "net.ipv4.tcp_rfc1337" = 1;
  };

  security.sudo.execWheelOnly = true;
}
