Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798641540;
	b=WXhQ5+pu0B4Sb3Z5/w3+FBvrHBcntjZOtk/uofRxEj83yhtzXFhJMd1o7JUFl9E35Nmz
	 Xt4+iQ1o3I6u/QHegTCf/18JU6vZLsFQgr+GUsyk1vZdMg7a8/t1GN9I21GTYczrAVT7/
	 xM0Dt8mA33D1WFSH1VAF1yWIVBIIswyWTsX6Z2T2roPqszC3m47UhK1E9zy4+anUCSJ0Z
	 ZUx3rU115ugO8H5LJf/SUC0xRB0XjxxvZ5BIgkQi3QNGgcgZqKgv2boo51zVF4EbbBgyS
	 kKBsruVe/Fx4JrKMkPgxf786Xs33Nxnex+OzSnyrMWAE6AkBqoDOoDV0CvM3cyAnYCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798641540;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=cQ2iNTfsHIprtkJlmN7EQULcTN7tIJUAHQTAGmWoXgc=;
	b=FZ++wwA8KfHoBUc1/rL3g9RIxXHTHPrx7xdyevAqJaX6kDAYfy5BsPXL1Qs1JVBOPAzA
	 PO24VbeOXE3ObUf5hF+QIvKMCHHONrpyp18DKbGrhdzywsQQryfjt3+vTYyjbZLz6ZC4m
	 7+bgNGrXQ/0siylMewCqswtrqrS7GiCZsVbwE3lZHVzzYEAuKpaUgHO1JO0PucKVYi4ll
	 FM4TSBPQh2nyGTFuigR/RtXbNgckH7OZRax43cbTj4jz6okE7XGh5d3L7DYIbyLDx7Zx1
	 j/K+UhcNoarWSdI8nSm7kyMrWDIOs7jWgkgvt5JPwxuDuY5RareIlFC82CRW+ap32Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OpXxbAx8;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30F87606A31F
	for <oe-kbuild-all@lists.linux.dev>; Wed, 30 Dec 2026 14:38:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30F87606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OpXxbAx8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798641540; x=1830177540;
  h=date:from:to:cc:subject:message-id;
  bh=cQ2iNTfsHIprtkJlmN7EQULcTN7tIJUAHQTAGmWoXgc=;
  b=OpXxbAx8Wms5xKyDCH7fhjnf9lKyal8MNAa3L9uMwNqzu+C6pDAHF2Pc
   SQeHtRBw576cuoCNNcfxDI5R4ZmEXNX6MGw9mDokxXAlSPaRE0TBa/S2O
   tF9vFWKTGk1JuZ6XJxN2PP0vAeiB7m+l1h4vG68aVk67wQgmVyMwPNc+R
   2YlkcKfa6vv+D/0hat0RRcaqieP/JJO63sAtbg00HFmew2k2aE0HzDclk
   G+xOSpiQenNWZhL0g6jHSYPJSdnox2qB6upVbtwtQ0T1fEvUDuC5fhfOH
   Eh4CDq6D/e9EtttyPvOKdoyl2SBDO+xFeOyEBixPEQyaZf77dv3LK3xLY
   g==;
X-CSE-ConnectionGUID: w3YlBS97Q/KRozgBinzAAg==
X-CSE-MsgGUID: nA3yCJQrS/y2EW+3rqpQQQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7485003"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7485003"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 06:38:59 -0800
X-CSE-ConnectionGUID: v/in92RBRlKs1Jd4Tlqo+w==
X-CSE-MsgGUID: e5eUIpi1TS2MkrPQbOnrIA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20566151"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 30 Dec 2026 06:38:56 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiupK-000000004dN-2AWm;
	Wed, 30 Dec 2026 14:38:54 +0000
Date: Wed, 30 Dec 2026 15:38:18 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android-mainline-riscv64] aarch64-linux-ld:
 phylink.c:undefined reference to `rtnl_is_locked'
Message-ID: <20261230153120.yKH4JLre-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Carlos,

FYI, the error/warning still remains.

tree:   https://android.googlesource.com/kernel/common android-mainline-riscv64
head:   2a1a6792d0a36b52b99f49af3e1843218a857c92
commit: ccf4fe000a868fef218d481fde838e6c5927faf2 Merge 477e31fd1e81 ("Merge tag 'erofs-for-6.19-rc1' of git://git.kernel.org/pub/scm/linux/kernel/git/xiang/erofs") into android-mainline
date:   1 year ago
config: arm64-randconfig-2003-20261229 (https://download.01.org/0day-ci/archive/20261230/20261230153120.yKH4JLre-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261230/20261230153120.yKH4JLre-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261230153120.yKH4JLre-lkp@intel.com/

All errors (new ones prefixed by >>):

   aarch64-linux-ld: hvc_console.c:(.text+0x14e4): undefined reference to `tty_wakeup'
   aarch64-linux-ld: hvc_console.c:(.text+0x1538): undefined reference to `tty_wakeup'
   aarch64-linux-ld: hvc_console.c:(.text+0x1574): undefined reference to `tty_flip_buffer_push'
   aarch64-linux-ld: drivers/tty/hvc/hvc_console.o: in function `hvc_install':
   hvc_console.c:(.text+0x1b20): undefined reference to `tty_port_install'
   aarch64-linux-ld: hvc_console.c:(.text+0x1b34): undefined reference to `tty_port_put'
   aarch64-linux-ld: drivers/tty/hvc/hvc_console.o: in function `hvc_open':
   hvc_console.c:(.text+0x1f44): undefined reference to `tty_port_tty_set'
   aarch64-linux-ld: drivers/tty/hvc/hvc_console.o: in function `hvc_close':
   hvc_console.c:(.text+0x20b8): undefined reference to `tty_hung_up_p'
   aarch64-linux-ld: hvc_console.c:(.text+0x211c): undefined reference to `tty_port_tty_set'
   aarch64-linux-ld: hvc_console.c:(.text+0x21e4): undefined reference to `tty_wait_until_sent'
   aarch64-linux-ld: drivers/tty/hvc/hvc_console.o: in function `hvc_instantiate':
   hvc_console.c:(.text+0x2638): undefined reference to `tty_port_put'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_set_fixed_link':
   phylink.c:(.text+0x758): undefined reference to `phy_caps_lookup'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_resolve_an_pause':
   phylink.c:(.text+0x88c): undefined reference to `linkmode_resolve_pause'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_pcs_neg_mode':
   phylink.c:(.text+0x117c): undefined reference to `phy_inband_caps'
   aarch64-linux-ld: phylink.c:(.text+0x136c): undefined reference to `netdev_printk'
   aarch64-linux-ld: phylink.c:(.text+0x1544): undefined reference to `netdev_printk'
   aarch64-linux-ld: phylink.c:(.text+0x1610): undefined reference to `phy_inband_caps'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_caps_to_linkmodes':
   phylink.c:(.text+0x1748): undefined reference to `phy_caps_linkmodes'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_rx_clk_stop_block':
   phylink.c:(.text+0x17a4): undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: phylink.c:(.text+0x1808): undefined reference to `netdev_printk'
   aarch64-linux-ld: phylink.c:(.text+0x1894): undefined reference to `phy_eee_rx_clock_stop'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_rx_clk_stop_unblock':
   phylink.c:(.text+0x18e4): undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: phylink.c:(.text+0x1944): undefined reference to `netdev_printk'
   aarch64-linux-ld: phylink.c:(.text+0x19d4): undefined reference to `phy_eee_rx_clock_stop'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_ethtool_get_pauseparam':
   phylink.c:(.text+0x1a2c): undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_disconnect_phy':
   phylink.c:(.text+0x1b64): undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: phylink.c:(.text+0x1c08): undefined reference to `phy_disconnect'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_prepare_resume':
   phylink.c:(.text+0x1c70): undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: phylink.c:(.text+0x1cb4): undefined reference to `phy_resume'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_ethtool_get_wol':
   phylink.c:(.text+0x1d30): undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: phylink.c:(.text+0x1dd4): undefined reference to `phy_ethtool_get_wol'
   aarch64-linux-ld: phylink.c:(.text+0x1e84): undefined reference to `phy_ethtool_get_wol'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_ethtool_set_wol':
   phylink.c:(.text+0x1f0c): undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: phylink.c:(.text+0x1f90): undefined reference to `phy_ethtool_set_wol'
   aarch64-linux-ld: phylink.c:(.text+0x1fc4): undefined reference to `phy_ethtool_get_wol'
   aarch64-linux-ld: phylink.c:(.text+0x20e4): undefined reference to `phy_ethtool_set_wol'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_get_eee_err':
   phylink.c:(.text+0x2164): undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: phylink.c:(.text+0x2180): undefined reference to `phy_get_eee_err'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_ethtool_get_eee':
   phylink.c:(.text+0x21ec): undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: phylink.c:(.text+0x223c): undefined reference to `phy_ethtool_get_eee'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_ethtool_set_eee':
   phylink.c:(.text+0x22f8): undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: phylink.c:(.text+0x2374): undefined reference to `phy_ethtool_set_eee'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_mii_c45_pcs_get_state':
   phylink.c:(.text+0x2450): undefined reference to `mdiobus_c45_read'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_mii_c22_pcs_get_state':
   phylink.c:(.text+0x2554): undefined reference to `mdiobus_read'
   aarch64-linux-ld: phylink.c:(.text+0x257c): undefined reference to `mdiobus_read'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_mii_c22_pcs_an_restart':
   phylink.c:(.text+0x2644): undefined reference to `mdiobus_read'
   aarch64-linux-ld: phylink.c:(.text+0x267c): undefined reference to `mdiobus_write'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_speed_down':
   phylink.c:(.text+0x26e8): undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: phylink.c:(.text+0x2724): undefined reference to `phy_speed_down'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_speed_up':
   phylink.c:(.text+0x27a4): undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: phylink.c:(.text+0x27dc): undefined reference to `phy_speed_up'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_mii_c22_pcs_config':
   phylink.c:(.text+0x2884): undefined reference to `mdiobus_modify_changed'
   aarch64-linux-ld: phylink.c:(.text+0x28e0): undefined reference to `mdiobus_modify'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_link_up.isra.0':
   phylink.c:(.text+0x2c94): undefined reference to `netdev_printk'
   aarch64-linux-ld: phylink.c:(.text+0x2cc0): undefined reference to `netif_carrier_on'
   aarch64-linux-ld: phylink.c:(.text+0x2d00): undefined reference to `phy_speed_to_str'
   aarch64-linux-ld: phylink.c:(.text+0x2d0c): undefined reference to `phy_duplex_to_str'
   aarch64-linux-ld: phylink.c:(.text+0x2d60): undefined reference to `netdev_printk'
   aarch64-linux-ld: phylink.c:(.text+0x2d7c): undefined reference to `phy_speed_to_str'
   aarch64-linux-ld: phylink.c:(.text+0x2d84): undefined reference to `phy_duplex_to_str'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_ethtool_set_pauseparam':
   phylink.c:(.text+0x2f2c): undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: phylink.c:(.text+0x303c): undefined reference to `linkmode_set_pause'
   aarch64-linux-ld: phylink.c:(.text+0x30f0): undefined reference to `phy_set_asym_pause'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_stop':
   phylink.c:(.text+0x31e8): undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: phylink.c:(.text+0x3204): undefined reference to `phy_stop'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_get_capabilities':
   phylink.c:(.text+0x3384): undefined reference to `phy_caps_from_interface'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_link_down':
   phylink.c:(.text+0x35c4): undefined reference to `netif_carrier_off'
   aarch64-linux-ld: phylink.c:(.text+0x36f0): undefined reference to `netdev_printk'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_suspend':
   phylink.c:(.text+0x38ac): undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: phylink.c:(.text+0x39d8): undefined reference to `netif_carrier_off'
   aarch64-linux-ld: phylink.c:(.text+0x3a64): undefined reference to `phy_may_wakeup'
>> aarch64-linux-ld: phylink.c:(.text+0x3a70): undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: phylink.c:(.text+0x3aa4): undefined reference to `phy_speed_down'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_phy_change':
   phylink.c:(.text+0x3e48): undefined reference to `phy_get_pause'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_validate_mac_and_pcs':
   phylink.c:(.text+0x4158): undefined reference to `netdev_printk'
   aarch64-linux-ld: phylink.c:(.text+0x4248): undefined reference to `netdev_printk'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_ethtool_nway_reset':
   phylink.c:(.text+0x43ec): undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: phylink.c:(.text+0x4408): undefined reference to `phy_restart_aneg'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_major_config':
   phylink.c:(.text+0x45a8): undefined reference to `netdev_printk'
   aarch64-linux-ld: phylink.c:(.text+0x46e4): undefined reference to `netdev_printk'
   aarch64-linux-ld: phylink.c:(.text+0x495c): undefined reference to `netdev_printk'
   aarch64-linux-ld: phylink.c:(.text+0x4aa4): undefined reference to `netdev_printk'
   aarch64-linux-ld: phylink.c:(.text+0x4b80): undefined reference to `netdev_printk'
   aarch64-linux-ld: phylink.c:(.text+0x4bcc): undefined reference to `phy_config_inband'
   aarch64-linux-ld: phylink.c:(.text+0x4c1c): undefined reference to `netdev_printk'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_start':
   phylink.c:(.text+0x4fac): undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: phylink.c:(.text+0x5078): undefined reference to `netdev_printk'
   aarch64-linux-ld: phylink.c:(.text+0x509c): undefined reference to `netif_carrier_off'
   aarch64-linux-ld: phylink.c:(.text+0x51dc): undefined reference to `phy_start'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_resume':
   phylink.c:(.text+0x5224): undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: phylink.c:(.text+0x527c): undefined reference to `phy_may_wakeup'
   aarch64-linux-ld: phylink.c:(.text+0x5288): undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: phylink.c:(.text+0x52b8): undefined reference to `phy_speed_up'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_validate_one':
   phylink.c:(.text+0x543c): undefined reference to `phy_get_rate_matching'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_mii_ioctl':
   phylink.c:(.text+0x5d38): undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: phylink.c:(.text+0x5dec): undefined reference to `mdiobus_c45_read'
   aarch64-linux-ld: phylink.c:(.text+0x5e94): undefined reference to `mdiobus_c45_read'
   aarch64-linux-ld: phylink.c:(.text+0x5eb8): undefined reference to `mdiobus_read'
   aarch64-linux-ld: phylink.c:(.text+0x5f20): undefined reference to `mdiobus_c45_write'
   aarch64-linux-ld: phylink.c:(.text+0x5fd4): undefined reference to `mdiobus_c45_write'
   aarch64-linux-ld: phylink.c:(.text+0x5ffc): undefined reference to `mdiobus_write'
   aarch64-linux-ld: phylink.c:(.text+0x6018): undefined reference to `phy_mii_ioctl'
   aarch64-linux-ld: phylink.c:(.text+0x61b8): undefined reference to `swphy_read_reg'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_ethtool_ksettings_get':
   phylink.c:(.text+0x63f0): undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: phylink.c:(.text+0x6410): undefined reference to `phy_ethtool_ksettings_get'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_parse_fixedlink':
   phylink.c:(.text+0x6a4c): undefined reference to `netdev_printk'
   aarch64-linux-ld: phylink.c:(.text+0x6a8c): undefined reference to `netdev_printk'
   aarch64-linux-ld: phylink.c:(.text+0x6bdc): undefined reference to `netdev_printk'
   aarch64-linux-ld: phylink.c:(.text+0x6c4c): undefined reference to `phy_caps_lookup'
   aarch64-linux-ld: phylink.c:(.text+0x6d48): undefined reference to `netdev_printk'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_bringup_phy':
   phylink.c:(.text+0x6e8c): undefined reference to `phy_support_asym_pause'
   aarch64-linux-ld: phylink.c:(.text+0x6f6c): undefined reference to `netdev_printk'
   aarch64-linux-ld: phylink.c:(.text+0x6fe4): undefined reference to `netdev_printk'
   aarch64-linux-ld: phylink.c:(.text+0x701c): undefined reference to `phy_get_rate_matching'
   aarch64-linux-ld: phylink.c:(.text+0x7140): undefined reference to `netdev_printk'
   aarch64-linux-ld: phylink.c:(.text+0x7170): undefined reference to `phy_attached_info_irq'
   aarch64-linux-ld: phylink.c:(.text+0x7200): undefined reference to `netdev_printk'
   aarch64-linux-ld: phylink.c:(.text+0x7304): undefined reference to `phy_support_eee'
   aarch64-linux-ld: phylink.c:(.text+0x739c): undefined reference to `phy_disable_eee'
   aarch64-linux-ld: phylink.c:(.text+0x73f8): undefined reference to `phy_eee_tx_clock_stop_capable'
   aarch64-linux-ld: phylink.c:(.text+0x7460): undefined reference to `phy_eee_rx_clock_stop'
   aarch64-linux-ld: phylink.c:(.text+0x7488): undefined reference to `phy_request_interrupt'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_connect_phy':
   phylink.c:(.text+0x75f8): undefined reference to `phy_attach_direct'
   aarch64-linux-ld: phylink.c:(.text+0x7630): undefined reference to `phy_detach'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_fwnode_phy_connect':
   phylink.c:(.text+0x7700): undefined reference to `fwnode_get_phy_node'
   aarch64-linux-ld: phylink.c:(.text+0x7738): undefined reference to `fwnode_phy_find_device'
   aarch64-linux-ld: phylink.c:(.text+0x77f0): undefined reference to `phy_attach_direct'
   aarch64-linux-ld: phylink.c:(.text+0x77fc): undefined reference to `phy_device_free'
   aarch64-linux-ld: phylink.c:(.text+0x7830): undefined reference to `phy_detach'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_parse_mode':
   phylink.c:(.text+0x7a9c): undefined reference to `netdev_printk'
   aarch64-linux-ld: phylink.c:(.text+0x7c28): undefined reference to `netdev_printk'
   aarch64-linux-ld: phylink.c:(.text+0x7c70): undefined reference to `netdev_printk'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_create':
   phylink.c:(.text+0x7e60): undefined reference to `netif_carrier_off'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_ethtool_ksettings_set':
   phylink.c:(.text+0x8170): undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: phylink.c:(.text+0x81fc): undefined reference to `phy_ethtool_ksettings_set'
   aarch64-linux-ld: phylink.c:(.text+0x82c0): undefined reference to `phy_caps_lookup'
   aarch64-linux-ld: phylink.c:(.text+0x84d0): undefined reference to `netdev_printk'
   aarch64-linux-ld: phylink.c:(.text+0x85f0): undefined reference to `netdev_printk'
   aarch64-linux-ld: phylink.c:(.text+0x86b8): undefined reference to `netdev_printk'
   aarch64-linux-ld: drivers/power/supply/da9150-charger.o: in function `da9150_charger_probe':
   da9150-charger.c:(.text+0xca8): undefined reference to `devm_usb_get_phy'
   aarch64-linux-ld: drivers/power/supply/rt9455_charger.o: in function `rt9455_probe':
   rt9455_charger.c:(.text+0x1fd4): undefined reference to `devm_usb_get_phy'
   aarch64-linux-ld: drivers/power/supply/isp1704_charger.o: in function `isp1704_charger_probe':
   isp1704_charger.c:(.text+0x300): undefined reference to `devm_usb_get_phy_by_phandle'
   aarch64-linux-ld: isp1704_charger.c:(.text+0x318): undefined reference to `devm_usb_get_phy'
   aarch64-linux-ld: drivers/power/supply/twl4030_charger.o: in function `twl4030_bci_probe':
   twl4030_charger.c:(.text+0x2244): undefined reference to `devm_usb_get_phy_by_node'
   aarch64-linux-ld: drivers/power/supply/bq25890_charger.o: in function `bq25890_probe':
   bq25890_charger.c:(.text+0x21b8): undefined reference to `devm_usb_get_phy'
   aarch64-linux-ld: drivers/power/supply/bq256xx_charger.o: in function `bq256xx_probe':
   bq256xx_charger.c:(.text+0x24bc): undefined reference to `devm_usb_get_phy'
   aarch64-linux-ld: bq256xx_charger.c:(.text+0x2580): undefined reference to `devm_usb_get_phy'

Kconfig warnings: (for reference only)
   WARNING: unmet direct dependencies detected for USB_PHY
   Depends on [n]: USB_SUPPORT [=n]
   Selected by [y]:
   - GKI_HIDDEN_USB_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for DRM_MIPI_DSI
   Depends on [n]: HAS_IOMEM [=y] && DRM [=n]
   Selected by [y]:
   - GKI_HIDDEN_DRM_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for PHYLINK
   Depends on [n]: NETDEVICES [=n]
   Selected by [y]:
   - GKI_HIDDEN_ETHERNET_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for PAGE_POOL
   Depends on [n]: NET [=n]
   Selected by [y]:
   - GKI_HIDDEN_NET_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for NET_DEVLINK
   Depends on [n]: NET [=n]
   Selected by [y]:
   - GKI_HIDDEN_NET_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for DIMLIB
   Depends on [n]: NET [=n]
   Selected by [y]:
   - GKI_HIDDEN_VIRTUAL_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for NET_PTP_CLASSIFY
   Depends on [n]: NET [=n]
   Selected by [y]:
   - GKI_HIDDEN_NET_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for HVC_DRIVER
   Depends on [n]: TTY [=n]
   Selected by [y]:
   - GKI_HIDDEN_VIRTUAL_CONFIGS [=y]

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
