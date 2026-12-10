Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895145;
	b=xVFbjP+76R/EPyJagx4X6VdygveNprwCLHtLeaFQNWyGidja6SzxIhxYv1heHeboKy1M
	 Zqq3LPs9NKld3DiaoU4SylEO3Qr3yigBOyRW4s8ZY5s00XvNJ7ImiSlKsVxsZNDPU98Xk
	 XvrLdEdMfO09MOnM40HWtwesrbubH4+FiKk0lD4AbVjhn0UFJVYkSjVF3T6QpKw37tNC8
	 sHMgTsfpGkyehXhsPTKDi8wCV1mELb3eEhizhwwHD+RoTdpRg1OJsXcfgaOgYC2MK+PXZ
	 paY94pkXX58pMchfmxgypkuO7GqjqDORaaWT5Zyi2+5mEcGbOvB+d4C5pE0jSMiWF9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895145;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=IMWAtMAJiBpQGlHtVLgzjVQq0drsXHyl0A5KGXxvZz0=;
	b=vW2u0Iow0LskkSqGzyXGX+YxbuCjW3a/UxS4afBOvREx+CRDFaYrxWu72uhEUK+ReU+A
	 9Jx0kegOqRIkA5jhCopBPcK2pHpyS8OJU5XO3uDiUhx9oECrpmiT8Jyek8cN6Z3V6w9OV
	 nM4GNMQ8ZtNxTdENNL5ZzhzX6+OJcO6/DDjQMBkrUhq4axQvzqCG/v430758kIlMZpadI
	 2jAMKCTYRAI1FtFIyUjeMGFo9+A1VJMA7IRcAlWq9kmmNHcXJYKDGTeEpL+tB/uJmpy4N
	 KVw/zB3k7v+z4USedx36oeaoJKLrKLQgdBzyGJlzIoQpV5TchEIT1sIRbbJvs8cpu4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KuuFuCsw;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9563960A5BCB
	for <oe-kbuild-all@lists.linux.dev>; Thu, 10 Dec 2026 09:32:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9563960A5BCB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KuuFuCsw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796895145; x=1828431145;
  h=date:from:to:cc:subject:message-id;
  bh=IMWAtMAJiBpQGlHtVLgzjVQq0drsXHyl0A5KGXxvZz0=;
  b=KuuFuCswODaj9zEKS9wGTAxBcYVfID7z84NyW3an/KFWpWpK+4Xf4pcZ
   x5TU38odMfB3fuoS6Wt111iWiGG3vcSlvRrm2aeoASo7V1PEVWiuR5hnW
   TZlCqCxLQBxVdWawxC1NvP2qxq3KumWXPxLnS3k5jM88EoGABoHJsYrwb
   hYrVBN8y+o24H6xBnTMenaZxPaBwnXvRDLvGwDvaWxCkqDXM2kE6L2Plg
   sywz4hmRxhITvP0dD8YMVyE5IJnB49qi1xvj+dc3ZEzVRn+hypqrVgs49
   EWx81xy9LfROyRvy4P+PRpH6ZpQfiI4ZLdlsZK/X/pzkhRWNXTH4NVx39
   Q==;
X-CSE-ConnectionGUID: 6T/uUxYvRn+MkqZwPyHHXQ==
X-CSE-MsgGUID: E+Wa5HgnRwm5xfFtV471zA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5736424"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5736424"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 01:32:25 -0800
X-CSE-ConnectionGUID: Y3lWcCBUSGSIuKo4DHiZRg==
X-CSE-MsgGUID: uef3owUwQE2cvniJg2j7yg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15752875"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 10 Dec 2026 01:32:23 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbaVg-000000001UN-2Gcr;
	Thu, 10 Dec 2026 09:32:20 +0000
Date: Thu, 10 Dec 2026 10:31:34 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android-mainline-riscv64 1/1]
 drivers/tty/hvc/hvc_console.c:1010:(.text+0x778): relocation truncated to
 fit: R_AARCH64_CALL26 against undefined symbol `tty_vhangup'
Message-ID: <20261210102606.p9UC1C5v-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android-mainline-riscv64
head:   44582f8fe3ab7ec761bfe41b77731f2db6e0c083
commit: 51786e2d1bdd897c83474e3f445611d97995e30c [1/1] Merge 61401a8724c2 ("Merge tag 'kbuild-v6.6' of git://git.kernel.org/pub/scm/linux/kernel/git/masahiroy/linux-kbuild") into android-mainline
config: arm64-randconfig-2000-20261209 (https://download.01.org/0day-ci/archive/20261210/20261210102606.p9UC1C5v-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 9.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261210/20261210102606.p9UC1C5v-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261210102606.p9UC1C5v-lkp@intel.com/

All errors (new ones prefixed by >>):

   aarch64-linux-ld: drivers/tty/hvc/hvc_console.o: in function `hvc_cleanup':
   drivers/tty/hvc/hvc_console.c:436: undefined reference to `tty_port_put'
   drivers/tty/hvc/hvc_console.c:436:(.text+0x2d8): relocation truncated to fit: R_AARCH64_CALL26 against undefined symbol `tty_port_put'
   aarch64-linux-ld: drivers/tty/hvc/hvc_console.o: in function `hvc_set_winsz':
   drivers/tty/hvc/hvc_console.c:572: undefined reference to `tty_port_tty_get'
   drivers/tty/hvc/hvc_console.c:572:(.text+0x428): relocation truncated to fit: R_AARCH64_CALL26 against undefined symbol `tty_port_tty_get'
   aarch64-linux-ld: drivers/tty/hvc/hvc_console.c:580: undefined reference to `tty_do_resize'
   drivers/tty/hvc/hvc_console.c:580:(.text+0x468): relocation truncated to fit: R_AARCH64_CALL26 against undefined symbol `tty_do_resize'
   aarch64-linux-ld: drivers/tty/hvc/hvc_console.o: in function `hvc_hangup':
   drivers/tty/hvc/hvc_console.c:464: undefined reference to `tty_port_tty_set'
   drivers/tty/hvc/hvc_console.c:464:(.text+0x65c): relocation truncated to fit: R_AARCH64_CALL26 against undefined symbol `tty_port_tty_set'
   aarch64-linux-ld: drivers/tty/hvc/hvc_console.o: in function `hvc_remove':
   drivers/tty/hvc/hvc_console.c:984: undefined reference to `tty_port_tty_get'
   drivers/tty/hvc/hvc_console.c:984:(.text+0x6cc): relocation truncated to fit: R_AARCH64_CALL26 against undefined symbol `tty_port_tty_get'
   aarch64-linux-ld: drivers/tty/hvc/hvc_console.c:1004: undefined reference to `tty_port_put'
   drivers/tty/hvc/hvc_console.c:1004:(.text+0x76c): relocation truncated to fit: R_AARCH64_CALL26 against undefined symbol `tty_port_put'
   aarch64-linux-ld: drivers/tty/hvc/hvc_console.c:1010: undefined reference to `tty_vhangup'
>> drivers/tty/hvc/hvc_console.c:1010:(.text+0x778): relocation truncated to fit: R_AARCH64_CALL26 against undefined symbol `tty_vhangup'
   aarch64-linux-ld: drivers/tty/hvc/hvc_console.o: in function `__hvc_poll':
   drivers/tty/hvc/hvc_console.c:661: undefined reference to `tty_port_tty_get'
   drivers/tty/hvc/hvc_console.c:661:(.text+0xbb8): relocation truncated to fit: R_AARCH64_CALL26 against undefined symbol `tty_port_tty_get'
   aarch64-linux-ld: drivers/tty/hvc/hvc_console.c:677: undefined reference to `tty_buffer_request_room'
   drivers/tty/hvc/hvc_console.c:677:(.text+0xc04): relocation truncated to fit: R_AARCH64_CALL26 against undefined symbol `tty_buffer_request_room'
   aarch64-linux-ld: drivers/tty/hvc/hvc_console.c:690: undefined reference to `tty_hangup'
   drivers/tty/hvc/hvc_console.c:690:(.text+0xcac): relocation truncated to fit: R_AARCH64_CALL26 against undefined symbol `tty_hangup'
   aarch64-linux-ld: drivers/tty/hvc/hvc_console.c:745: undefined reference to `tty_wakeup'
   drivers/tty/hvc/hvc_console.c:745:(.text+0xcd4): additional relocation overflows omitted from the output
   aarch64-linux-ld: drivers/tty/hvc/hvc_console.c:755: undefined reference to `tty_flip_buffer_push'
   aarch64-linux-ld: drivers/tty/hvc/hvc_console.o: in function `tty_insert_flip_char':
   include/linux/tty_flip.h:77: undefined reference to `__tty_insert_flip_string_flags'
   aarch64-linux-ld: drivers/tty/hvc/hvc_console.o: in function `hvc_install':
   drivers/tty/hvc/hvc_console.c:337: undefined reference to `tty_port_install'
   aarch64-linux-ld: drivers/tty/hvc/hvc_console.c:339: undefined reference to `tty_port_put'
   aarch64-linux-ld: drivers/tty/hvc/hvc_console.o: in function `hvc_instantiate':
   drivers/tty/hvc/hvc_console.c:298: undefined reference to `tty_port_put'
   aarch64-linux-ld: drivers/tty/hvc/hvc_console.o: in function `hvc_init':
   drivers/tty/hvc/hvc_console.c:1024: undefined reference to `__tty_alloc_driver'
   aarch64-linux-ld: drivers/tty/hvc/hvc_console.c:1036: undefined reference to `tty_std_termios'
   aarch64-linux-ld: drivers/tty/hvc/hvc_console.c:1036: undefined reference to `tty_std_termios'
   aarch64-linux-ld: drivers/tty/hvc/hvc_console.c:1048: undefined reference to `tty_register_driver'
   aarch64-linux-ld: drivers/tty/hvc/hvc_console.c:1066: undefined reference to `tty_driver_kref_put'
   aarch64-linux-ld: drivers/tty/hvc/hvc_console.o: in function `hvc_alloc':
   drivers/tty/hvc/hvc_console.c:936: undefined reference to `tty_port_init'
   aarch64-linux-ld: drivers/tty/hvc/hvc_console.o: in function `hvc_close':
   drivers/tty/hvc/hvc_console.c:394: undefined reference to `tty_hung_up_p'
   aarch64-linux-ld: drivers/tty/hvc/hvc_console.c:402: undefined reference to `tty_port_tty_set'
   aarch64-linux-ld: drivers/tty/hvc/hvc_console.c:422: undefined reference to `tty_wait_until_sent'
   aarch64-linux-ld: drivers/tty/hvc/hvc_console.o: in function `hvc_open':
   drivers/tty/hvc/hvc_console.c:362: undefined reference to `tty_port_tty_set'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_init_eee':
   drivers/net/phy/phylink.c:2686: undefined reference to `phy_init_eee'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_mii_emul_read':
   drivers/net/phy/phylink.c:2746: undefined reference to `swphy_read_reg'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_ethtool_get_pauseparam':
   drivers/net/phy/phylink.c:2557: undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_disconnect_phy':
   drivers/net/phy/phylink.c:1990: undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: drivers/net/phy/phylink.c:2001: undefined reference to `phy_disconnect'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_ethtool_get_wol':
   drivers/net/phy/phylink.c:2249: undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: drivers/net/phy/phylink.c:2255: undefined reference to `phy_ethtool_get_wol'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_ethtool_set_wol':
   drivers/net/phy/phylink.c:2274: undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: drivers/net/phy/phylink.c:2277: undefined reference to `phy_ethtool_set_wol'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_get_eee_err':
   drivers/net/phy/phylink.c:2665: undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: drivers/net/phy/phylink.c:2668: undefined reference to `phy_get_eee_err'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_ethtool_get_eee':
   drivers/net/phy/phylink.c:2701: undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: drivers/net/phy/phylink.c:2704: undefined reference to `phy_ethtool_get_eee'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_ethtool_set_eee':
   drivers/net/phy/phylink.c:2719: undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: drivers/net/phy/phylink.c:2722: undefined reference to `phy_ethtool_set_eee'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_speed_down':
   drivers/net/phy/phylink.c:2976: undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: drivers/net/phy/phylink.c:2979: undefined reference to `phy_speed_down'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_ethtool_nway_reset':
   drivers/net/phy/phylink.c:2539: undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: drivers/net/phy/phylink.c:2542: undefined reference to `phy_restart_aneg'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_link_down':
   drivers/net/phy/phylink.c:1405: undefined reference to `netif_carrier_off'
   aarch64-linux-ld: drivers/net/phy/phylink.c:1408: undefined reference to `netdev_printk'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_mii_c45_pcs_get_state':
   drivers/net/phy/phylink.c:3710: undefined reference to `mdiobus_c45_read'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_resolve_an_pause':
   drivers/net/phy/phylink.c:1012: undefined reference to `linkmode_resolve_pause'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_speed_up':
   drivers/net/phy/phylink.c:2999: undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: drivers/net/phy/phylink.c:3002: undefined reference to `phy_speed_up'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_mii_c22_pcs_config':
   drivers/net/phy/phylink.c:3659: undefined reference to `mdiobus_modify_changed'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `mdiodev_modify':
   include/linux/mdio.h:607: undefined reference to `mdiobus_modify'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_phy_change':
   drivers/net/phy/phylink.c:1731: undefined reference to `phy_get_pause'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `mdiodev_read':
   include/linux/mdio.h:595: undefined reference to `mdiobus_read'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `mdiodev_write':
   include/linux/mdio.h:601: undefined reference to `mdiobus_write'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_major_config':
   drivers/net/phy/phylink.c:1152: undefined reference to `netdev_printk'
   aarch64-linux-ld: drivers/net/phy/phylink.c:1190: undefined reference to `netdev_printk'
   aarch64-linux-ld: drivers/net/phy/phylink.c:1202: undefined reference to `netdev_printk'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_start':
   drivers/net/phy/phylink.c:2069: undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: drivers/net/phy/phylink.c:2071: undefined reference to `netdev_printk'
   aarch64-linux-ld: drivers/net/phy/phylink.c:2077: undefined reference to `netif_carrier_off'
   aarch64-linux-ld: drivers/net/phy/phylink.c:2117: undefined reference to `phy_start'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_resume':
   drivers/net/phy/phylink.c:2210: undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `mdiodev_read':
   include/linux/mdio.h:595: undefined reference to `mdiobus_read'
   aarch64-linux-ld: include/linux/mdio.h:595: undefined reference to `mdiobus_read'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_mii_ioctl':
   drivers/net/phy/phylink.c:2905: undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_phy_read':
   drivers/net/phy/phylink.c:2789: undefined reference to `mdiobus_c45_read'
   aarch64-linux-ld: drivers/net/phy/phylink.c:2793: undefined reference to `mdiobus_read'

Kconfig warnings: (for reference only)
   WARNING: unmet direct dependencies detected for PHYLINK
   Depends on [n]: NETDEVICES [=n]
   Selected by [y]:
   - GKI_HIDDEN_ETHERNET_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for SND_PCM_ELD
   Depends on [n]: SOUND [=n] && SND [=n]
   Selected by [y]:
   - GKI_HIDDEN_SND_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for HVC_DRIVER
   Depends on [n]: TTY [=n]
   Selected by [y]:
   - GKI_HIDDEN_VIRTUAL_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for WEXT_PROC
   Depends on [n]: NET [=n] && WIRELESS [=n] && PROC_FS [=y] && WEXT_CORE [=y]
   Selected by [y]:
   - GKI_LEGACY_WEXT_ALLCONFIG [=y]
   WARNING: unmet direct dependencies detected for PAGE_POOL
   Depends on [n]: NET [=n]
   Selected by [y]:
   - GKI_HIDDEN_NET_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for SND_INTEL_NHLT
   Depends on [n]: SOUND [=n] && SND [=n]
   Selected by [y]:
   - GKI_HIDDEN_SND_CONFIGS [=y] && ACPI [=y]
   WARNING: unmet direct dependencies detected for WEXT_PRIV
   Depends on [n]: NET [=n] && WIRELESS [=n]
   Selected by [y]:
   - GKI_LEGACY_WEXT_ALLCONFIG [=y]
   WARNING: unmet direct dependencies detected for WEXT_SPY
   Depends on [n]: NET [=n] && WIRELESS [=n]
   Selected by [y]:
   - GKI_LEGACY_WEXT_ALLCONFIG [=y]
   WARNING: unmet direct dependencies detected for WIRELESS_EXT
   Depends on [n]: NET [=n] && WIRELESS [=n]
   Selected by [y]:
   - GKI_LEGACY_WEXT_ALLCONFIG [=y]
   WARNING: unmet direct dependencies detected for WEXT_CORE
   Depends on [n]: NET [=n] && WIRELESS [=n] && (CFG80211_WEXT [=n] || WIRELESS_EXT [=y])
   Selected by [y]:
   - GKI_LEGACY_WEXT_ALLCONFIG [=y]
   WARNING: unmet direct dependencies detected for NET_PTP_CLASSIFY
   Depends on [n]: NET [=n]
   Selected by [y]:
   - GKI_HIDDEN_NET_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for SND_JACK
   Depends on [n]: SOUND [=n] && SND [=n]
   Selected by [y]:
   - GKI_HIDDEN_SND_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for SND_VMASTER
   Depends on [n]: SOUND [=n] && SND [=n]
   Selected by [y]:
   - GKI_HIDDEN_SND_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for CAN_RX_OFFLOAD
   Depends on [n]: NETDEVICES [=n] && CAN_DEV [=n] && CAN_NETLINK [=n]
   Selected by [y]:
   - GKI_HIDDEN_MCP251XFD_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for SND_PCM_IEC958
   Depends on [n]: SOUND [=n] && SND [=n]
   Selected by [y]:
   - GKI_HIDDEN_SND_SOC_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for SND_JACK_INPUT_DEV
   Depends on [n]: SOUND [=n] && SND [=n] && SND_JACK [=y]
   Selected by [y]:
   - GKI_HIDDEN_SND_CONFIGS [=y]


vim +1010 drivers/tty/hvc/hvc_console.c

^1da177e4c3f41 drivers/char/hvc_console.c    Linus Torvalds         2005-04-16   978  
934752d8a4aaae drivers/char/hvc_console.c    Hendrik Brueckner      2008-10-13   979  int hvc_remove(struct hvc_struct *hp)
^1da177e4c3f41 drivers/char/hvc_console.c    Linus Torvalds         2005-04-16   980  {
^1da177e4c3f41 drivers/char/hvc_console.c    Linus Torvalds         2005-04-16   981  	unsigned long flags;
^1da177e4c3f41 drivers/char/hvc_console.c    Linus Torvalds         2005-04-16   982  	struct tty_struct *tty;
^1da177e4c3f41 drivers/char/hvc_console.c    Linus Torvalds         2005-04-16   983  
85bbc003b24335 drivers/tty/hvc/hvc_console.c Jiri Slaby             2012-04-02   984  	tty = tty_port_tty_get(&hp->port);
^1da177e4c3f41 drivers/char/hvc_console.c    Linus Torvalds         2005-04-16   985  
19fa6e601b251f drivers/tty/hvc/hvc_console.c Denis Kirjanov         2017-03-30   986  	console_lock();
85bbc003b24335 drivers/tty/hvc/hvc_console.c Jiri Slaby             2012-04-02   987  	spin_lock_irqsave(&hp->lock, flags);
92057a493af4bb drivers/tty/hvc/hvc_console.c Benjamin Herrenschmidt 2012-07-23   988  	if (hp->index < MAX_NR_HVC_CONSOLES) {
^1da177e4c3f41 drivers/char/hvc_console.c    Linus Torvalds         2005-04-16   989  		vtermnos[hp->index] = -1;
92057a493af4bb drivers/tty/hvc/hvc_console.c Benjamin Herrenschmidt 2012-07-23   990  		cons_ops[hp->index] = NULL;
92057a493af4bb drivers/tty/hvc/hvc_console.c Benjamin Herrenschmidt 2012-07-23   991  	}
^1da177e4c3f41 drivers/char/hvc_console.c    Linus Torvalds         2005-04-16   992  
^1da177e4c3f41 drivers/char/hvc_console.c    Linus Torvalds         2005-04-16   993  	/* Don't whack hp->irq because tty_hangup() will need to free the irq. */
^1da177e4c3f41 drivers/char/hvc_console.c    Linus Torvalds         2005-04-16   994  
^1da177e4c3f41 drivers/char/hvc_console.c    Linus Torvalds         2005-04-16   995  	spin_unlock_irqrestore(&hp->lock, flags);
19fa6e601b251f drivers/tty/hvc/hvc_console.c Denis Kirjanov         2017-03-30   996  	console_unlock();
^1da177e4c3f41 drivers/char/hvc_console.c    Linus Torvalds         2005-04-16   997  
^1da177e4c3f41 drivers/char/hvc_console.c    Linus Torvalds         2005-04-16   998  	/*
12b20ded6f980d drivers/char/hvc_console.c    Greg Kroah-Hartman     2007-11-28   999  	 * We 'put' the instance that was grabbed when the kref instance
12b20ded6f980d drivers/char/hvc_console.c    Greg Kroah-Hartman     2007-11-28  1000  	 * was initialized using kref_init().  Let the last holder of this
e74d098c66543d drivers/char/hvc_console.c    Amit Shah              2010-03-12  1001  	 * kref cause it to be removed, which will probably be the tty_vhangup
^1da177e4c3f41 drivers/char/hvc_console.c    Linus Torvalds         2005-04-16  1002  	 * below.
^1da177e4c3f41 drivers/char/hvc_console.c    Linus Torvalds         2005-04-16  1003  	 */
f3d9f25097b62e drivers/tty/hvc/hvc_console.c Jiri Slaby             2012-04-02  1004  	tty_port_put(&hp->port);
^1da177e4c3f41 drivers/char/hvc_console.c    Linus Torvalds         2005-04-16  1005  
^1da177e4c3f41 drivers/char/hvc_console.c    Linus Torvalds         2005-04-16  1006  	/*
e74d098c66543d drivers/char/hvc_console.c    Amit Shah              2010-03-12  1007  	 * This function call will auto chain call hvc_hangup.
^1da177e4c3f41 drivers/char/hvc_console.c    Linus Torvalds         2005-04-16  1008  	 */
e74d098c66543d drivers/char/hvc_console.c    Amit Shah              2010-03-12  1009  	if (tty) {
e74d098c66543d drivers/char/hvc_console.c    Amit Shah              2010-03-12 @1010  		tty_vhangup(tty);
e74d098c66543d drivers/char/hvc_console.c    Amit Shah              2010-03-12  1011  		tty_kref_put(tty);
e74d098c66543d drivers/char/hvc_console.c    Amit Shah              2010-03-12  1012  	}
^1da177e4c3f41 drivers/char/hvc_console.c    Linus Torvalds         2005-04-16  1013  	return 0;
^1da177e4c3f41 drivers/char/hvc_console.c    Linus Torvalds         2005-04-16  1014  }
c0cefebc0b6ae1 drivers/char/hvc_console.c    Amit Shah              2009-11-27  1015  EXPORT_SYMBOL_GPL(hvc_remove);
^1da177e4c3f41 drivers/char/hvc_console.c    Linus Torvalds         2005-04-16  1016  

:::::: The code at line 1010 was first introduced by commit
:::::: e74d098c66543d0731de62eb747ccd5b636a6f4c hvc_console: Fix race between hvc_close and hvc_remove

:::::: TO: Amit Shah <amit.shah@redhat.com>
:::::: CC: Greg Kroah-Hartman <gregkh@suse.de>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
