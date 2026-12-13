Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797145543;
	b=NW3VRdrjWQWFrFcRikxkGKEGthvbhhavgeE60CVHIF/Kj300WvUBcTajemhPTYKlXu7K
	 XKyGLk8cD1aWxUM9ArohgVDqCk6Fy3+UvckPdhLzA+ayoKFKaawTEYhLKH1kVoYMEmGYz
	 FwxpKOG8vJQ7/LlSeN+U2Ge0tpx5OP3p0po7+T9tJ0YnBRm+JVjzCbo60xIOExixp7EiR
	 XUbt10B1mgVlh/CVhC68pz5SazHudXrWR5wyPdg7+OhSpBEAJbMwGlaYFNuTN9C1A22cd
	 0aRGLpwyvrVkrJVjpm2IFgsHWHn4OOYDWC75eWLXy7stOhb50wnwoqcCv8FcLcOt2ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797145543;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=uSVi9o5H5B7J2+lodoOlzdZ1zA++SHAFAzyIw8tHUqk=;
	b=TjWNLO5VULGbJZt0OjUgJbUlaK69v3W4LNM0NR1EZ+iE5TgoydLNXtzRM7atimqqx2NF
	 7qbA16r0mBLL74PLAt+5v3OljVB9ZFpelDVwZ5ZKj2R4Mg5zf8GZ0/MrCCTYGSXxSEwi2
	 /MeCvTLP/wB3+hqAZfFwOD7iBKmazBzJhcJWME8yVajzMzQv9I4mu7AS9KCCQj2PoEbAr
	 rgywHDbK77fmwxNwWd9l4bbhBGEzy5vlrsamtK/ee/Bswxy6Wx2LYsmCT8rK/eDQ+fPiP
	 Mmu/odZXdZK0X3Le57N4kpQJHDTgbncxnSO88Cx3Rea6Ii/kcakJthjmST+dhkJ/F0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BU0kn67y;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BBE0606A31D
	for <oe-kbuild-all@lists.linux.dev>; Sun, 13 Dec 2026 07:05:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BBE0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BU0kn67y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797145542; x=1828681542;
  h=date:from:to:cc:subject:message-id;
  bh=uSVi9o5H5B7J2+lodoOlzdZ1zA++SHAFAzyIw8tHUqk=;
  b=BU0kn67yTJMC1fm053g3yH45Ey5rIdNDiqYvPRYkZM2sPwNb2UqV4Yth
   gQamsXGVqsY+MW5ndWBp5Chln6WcACo1YgapjX6s/Y9RPdvNgJR5JSujN
   PhbDHC1Y8ZeQ0Sqog9Qfw2ec/mIiOE1cvQZwlg8RYUretkJUZbJhs2Ta+
   I8jGo2ykpxV9Os2OqLsNIe+9ejqjG5G+OZa4XwEnMtIOiyKtiOMwgGCCg
   prvoKL42JVX8BTsbDacPWyj4d3vbjRTvc29Gayga5c0E6GM4yC16swzqN
   IJ/SpcQBWG+BDjYat7M60YgSkF6nYX9OubqUJLALTHZfBorwyPfw095Xv
   w==;
X-CSE-ConnectionGUID: Bvb//vp7RKCs+j863FZhuw==
X-CSE-MsgGUID: ir51M28TRJ+iivkJMSuyPw==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6170232"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="6170232"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 23:05:41 -0800
X-CSE-ConnectionGUID: OkcIK6I6SzKdoDtxXKBTrQ==
X-CSE-MsgGUID: ek8Z7eGERKClttdcydvNhQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="16191334"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 12 Dec 2026 23:05:40 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcdeM-000000002Nz-05gy;
	Sun, 13 Dec 2026 07:05:38 +0000
Date: Sun, 13 Dec 2026 08:05:00 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android-mainline 117/117]
 drivers/net/phy/phylink.c:2585:undefined reference to `phy_may_wakeup'
Message-ID: <20261213075646.eH16YXKu-lkp@intel.com>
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

tree:   https://android.googlesource.com/kernel/common android-mainline
head:   7167ec4a7600c2750898088d4220c62bf453cbba
commit: ccf4fe000a868fef218d481fde838e6c5927faf2 [117/117] Merge 477e31fd1e81 ("Merge tag 'erofs-for-6.19-rc1' of git://git.kernel.org/pub/scm/linux/kernel/git/xiang/erofs") into android-mainline
config: arm64-randconfig-r2106-20261212 (https://download.01.org/0day-ci/archive/20261213/20261213075646.eH16YXKu-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 15.3.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261213/20261213075646.eH16YXKu-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261213075646.eH16YXKu-lkp@intel.com/

All errors (new ones prefixed by >>):

   aarch64-linux-ld: Unexpected GOT/PLT entries detected!
   aarch64-linux-ld: Unexpected run-time procedure linkages detected!
   aarch64-linux-ld: drivers/power/supply/rt9455_charger.o: in function `rt9455_probe':
   drivers/power/supply/rt9455_charger.c:1638:(.text+0x1408): undefined reference to `devm_usb_get_phy'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_set_fixed_link':
   drivers/net/phy/phylink.c:1800:(.text+0x2bc): undefined reference to `phy_caps_lookup'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_pcs_neg_mode':
   drivers/net/phy/phylink.c:1110:(.text+0x4f0): undefined reference to `phy_inband_caps'
   aarch64-linux-ld: drivers/net/phy/phylink.c:1112:(.text+0x630): undefined reference to `__dynamic_netdev_dbg'
   aarch64-linux-ld: drivers/net/phy/phylink.c:1146:(.text+0x900): undefined reference to `netdev_printk'
   aarch64-linux-ld: drivers/net/phy/phylink.c:1209:(.text+0x988): undefined reference to `netdev_printk'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_mac_config':
   drivers/net/phy/phylink.c:1010:(.text+0xb38): undefined reference to `phy_rate_matching_to_str'
   aarch64-linux-ld: drivers/net/phy/phylink.c:1010:(.text+0xb74): undefined reference to `__dynamic_netdev_dbg'
   aarch64-linux-ld: drivers/net/phy/phylink.c:1010:(.text+0xbf0): undefined reference to `phy_rate_matching_to_str'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_caps_to_linkmodes':
   drivers/net/phy/phylink.c:379:(.text+0xce4): undefined reference to `phy_caps_linkmodes'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_ethtool_get_pauseparam':
   drivers/net/phy/phylink.c:3169:(.text+0xd58): undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_disconnect_phy':
   drivers/net/phy/phylink.c:2340:(.text+0xe54): undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: drivers/net/phy/phylink.c:2357:(.text+0xeb8): undefined reference to `phy_disconnect'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_get_eee_err':
   drivers/net/phy/phylink.c:3277:(.text+0xf54): undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: drivers/net/phy/phylink.c:3280:(.text+0xf60): undefined reference to `phy_get_eee_err'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `mdiodev_read':
   include/linux/mdio.h:629:(.text+0xfe0): undefined reference to `mdiobus_read'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `mdiodev_write':
   include/linux/mdio.h:635:(.text+0xff8): undefined reference to `mdiobus_write'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_ethtool_set_wol':
   drivers/net/phy/phylink.c:2766:(.text+0x1124): undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: drivers/net/phy/phylink.c:2772:(.text+0x1168): undefined reference to `phy_ethtool_set_wol'
   aarch64-linux-ld: drivers/net/phy/phylink.c:2776:(.text+0x1184): undefined reference to `phy_ethtool_get_wol'
   aarch64-linux-ld: drivers/net/phy/phylink.c:2801:(.text+0x124c): undefined reference to `phy_ethtool_set_wol'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_activate_lpi':
   drivers/net/phy/phylink.c:1514:(.text+0x1418): undefined reference to `__dynamic_netdev_dbg'
   aarch64-linux-ld: drivers/net/phy/phylink.c:1509:(.text+0x1450): undefined reference to `__dynamic_netdev_dbg'
   aarch64-linux-ld: drivers/net/phy/phylink.c:1523:(.text+0x15e8): undefined reference to `netdev_printk'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_rx_clk_stop_block':
   drivers/net/phy/phylink.c:2523:(.text+0x1614): undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: drivers/net/phy/phylink.c:2538:(.text+0x1664): undefined reference to `phy_eee_rx_clock_stop'
   aarch64-linux-ld: drivers/net/phy/phylink.c:2526:(.text+0x1700): undefined reference to `netdev_printk'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_rx_clk_stop_unblock':
   drivers/net/phy/phylink.c:2552:(.text+0x1754): undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: drivers/net/phy/phylink.c:2567:(.text+0x17a4): undefined reference to `phy_eee_rx_clock_stop'
   aarch64-linux-ld: drivers/net/phy/phylink.c:2555:(.text+0x1840): undefined reference to `netdev_printk'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_phy_pm_speed_ctrl':
>> drivers/net/phy/phylink.c:2585:(.text+0x18c0): undefined reference to `phy_may_wakeup'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_prepare_resume':
   drivers/net/phy/phylink.c:2655:(.text+0x1958): undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: drivers/net/phy/phylink.c:2664:(.text+0x19a8): undefined reference to `phy_resume'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_ethtool_get_eee':
   drivers/net/phy/phylink.c:3295:(.text+0x1a18): undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: drivers/net/phy/phylink.c:3301:(.text+0x1a48): undefined reference to `phy_ethtool_get_eee'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_ethtool_set_eee':
   drivers/net/phy/phylink.c:3322:(.text+0x1bac): undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: drivers/net/phy/phylink.c:3338:(.text+0x1c00): undefined reference to `phy_ethtool_set_eee'
   aarch64-linux-ld: drivers/net/phy/phylink.c:3324:(.text+0x1cec): undefined reference to `__dynamic_netdev_dbg'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `mdiodev_modify':
   include/linux/mdio.h:641:(.text+0x204c): undefined reference to `mdiobus_modify'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_mii_c22_pcs_config':
   drivers/net/phy/phylink.c:4288:(.text+0x2098): undefined reference to `mdiobus_modify_changed'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_mii_c45_pcs_get_state':
   drivers/net/phy/phylink.c:4339:(.text+0x20e4): undefined reference to `mdiobus_c45_read'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_resolve_an_pause':
   drivers/net/phy/phylink.c:869:(.text+0x21e0): undefined reference to `linkmode_resolve_pause'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `mdiodev_read':
   include/linux/mdio.h:629:(.text+0x286c): undefined reference to `mdiobus_read'
   aarch64-linux-ld: include/linux/mdio.h:629:(.text+0x2880): undefined reference to `mdiobus_read'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_speed_up':
   drivers/net/phy/phylink.c:3618:(.text+0x2954): undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: drivers/net/phy/phylink.c:3621:(.text+0x298c): undefined reference to `phy_speed_up'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_speed_down':
   drivers/net/phy/phylink.c:3595:(.text+0x29d8): undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: drivers/net/phy/phylink.c:3598:(.text+0x2a18): undefined reference to `phy_speed_down'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_link_up':
   drivers/net/phy/phylink.c:1576:(.text+0x2b20): undefined reference to `netif_carrier_on'
   aarch64-linux-ld: drivers/net/phy/phylink.c:1578:(.text+0x2bd8): undefined reference to `phy_speed_to_str'
   aarch64-linux-ld: drivers/net/phy/phylink.c:1578:(.text+0x2be4): undefined reference to `phy_duplex_to_str'
   aarch64-linux-ld: drivers/net/phy/phylink.c:1578:(.text+0x2c2c): undefined reference to `phy_speed_to_str'
   aarch64-linux-ld: drivers/net/phy/phylink.c:1578:(.text+0x2c38): undefined reference to `phy_duplex_to_str'
   aarch64-linux-ld: drivers/net/phy/phylink.c:1578:(.text+0x2c70): undefined reference to `netdev_printk'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_change_inband_advert':
   drivers/net/phy/phylink.c:1371:(.text+0x2e2c): undefined reference to `__dynamic_netdev_dbg'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_ethtool_set_pauseparam':
   drivers/net/phy/phylink.c:3189:(.text+0x2f1c): undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: drivers/net/phy/phylink.c:3224:(.text+0x2fa4): undefined reference to `linkmode_set_pause'
   aarch64-linux-ld: drivers/net/phy/phylink.c:3247:(.text+0x2fec): undefined reference to `phy_set_asym_pause'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_ethtool_get_wol':
   drivers/net/phy/phylink.c:2722:(.text+0x3098): undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: drivers/net/phy/phylink.c:2729:(.text+0x30d8): undefined reference to `phy_ethtool_get_wol'
   aarch64-linux-ld: drivers/net/phy/phylink.c:2743:(.text+0x3144): undefined reference to `phy_ethtool_get_wol'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_mii_ioctl':
   drivers/net/phy/phylink.c:3524:(.text+0x3220): undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_phy_read':
   drivers/net/phy/phylink.c:3408:(.text+0x328c): undefined reference to `mdiobus_c45_read'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_mii_ioctl':
   drivers/net/phy/phylink.c:3547:(.text+0x3324): undefined reference to `phy_mii_ioctl'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_phy_write':
   drivers/net/phy/phylink.c:3449:(.text+0x33b0): undefined reference to `mdiobus_c45_write'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_phy_read':
   drivers/net/phy/phylink.c:3382:(.text+0x3410): undefined reference to `mdiobus_c45_read'
   aarch64-linux-ld: drivers/net/phy/phylink.c:3412:(.text+0x3424): undefined reference to `mdiobus_read'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_mii_emul_read':
   drivers/net/phy/phylink.c:3365:(.text+0x34a0): undefined reference to `swphy_read_reg'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_phy_write':
   drivers/net/phy/phylink.c:3424:(.text+0x3508): undefined reference to `mdiobus_c45_write'
   aarch64-linux-ld: drivers/net/phy/phylink.c:3453:(.text+0x351c): undefined reference to `mdiobus_write'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_major_config':
   drivers/net/phy/phylink.c:1244:(.text+0x37b4): undefined reference to `__dynamic_netdev_dbg'
   aarch64-linux-ld: drivers/net/phy/phylink.c:1340:(.text+0x3918): undefined reference to `phy_config_inband'
   aarch64-linux-ld: drivers/net/phy/phylink.c:1266:(.text+0x3ac0): undefined reference to `__dynamic_netdev_dbg'
   aarch64-linux-ld: drivers/net/phy/phylink.c:1277:(.text+0x3bc0): undefined reference to `netdev_printk'
   aarch64-linux-ld: drivers/net/phy/phylink.c:1342:(.text+0x3c00): undefined reference to `netdev_printk'
   aarch64-linux-ld: drivers/net/phy/phylink.c:1306:(.text+0x3c20): undefined reference to `netdev_printk'
   aarch64-linux-ld: drivers/net/phy/phylink.c:1332:(.text+0x3c98): undefined reference to `netdev_printk'
   aarch64-linux-ld: drivers/net/phy/phylink.c:1319:(.text+0x3cb8): undefined reference to `netdev_printk'
   aarch64-linux-ld: drivers/net/phy/phylink.o:drivers/net/phy/phylink.c:1253: more undefined references to `netdev_printk' follow
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_stop':
   drivers/net/phy/phylink.c:2493:(.text+0x3ed4): undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: drivers/net/phy/phylink.c:2498:(.text+0x3ee0): undefined reference to `phy_stop'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_get_capabilities':
   drivers/net/phy/phylink.c:437:(.text+0x3fdc): undefined reference to `phy_caps_from_interface'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_link_down':
   drivers/net/phy/phylink.c:1590:(.text+0x429c): undefined reference to `netif_carrier_off'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_deactivate_lpi':
   drivers/net/phy/phylink.c:1496:(.text+0x4360): undefined reference to `__dynamic_netdev_dbg'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_link_down':
   drivers/net/phy/phylink.c:1596:(.text+0x43e0): undefined reference to `netdev_printk'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_start':
   drivers/net/phy/phylink.c:2425:(.text+0x4994): undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: drivers/net/phy/phylink.c:2433:(.text+0x49b4): undefined reference to `netif_carrier_off'
   aarch64-linux-ld: drivers/net/phy/phylink.c:2473:(.text+0x49f0): undefined reference to `phy_start'
   aarch64-linux-ld: drivers/net/phy/phylink.c:2427:(.text+0x4b4c): undefined reference to `netdev_printk'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_resume':
   drivers/net/phy/phylink.c:2677:(.text+0x4c14): undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_speed_up':
   drivers/net/phy/phylink.c:3618:(.text+0x4cc8): undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: drivers/net/phy/phylink.c:3621:(.text+0x4cdc): undefined reference to `phy_speed_up'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_suspend':
   drivers/net/phy/phylink.c:2607:(.text+0x4d58): undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: drivers/net/phy/phylink.c:2626:(.text+0x4dc0): undefined reference to `netif_carrier_off'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_speed_down':
   drivers/net/phy/phylink.c:3595:(.text+0x4de4): undefined reference to `rtnl_is_locked'
   aarch64-linux-ld: drivers/net/phy/phylink.c:3598:(.text+0x4dfc): undefined reference to `phy_speed_down'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_link_changed':
   drivers/net/phy/phylink.c:2367:(.text+0x4f2c): undefined reference to `__dynamic_netdev_dbg'
   aarch64-linux-ld: drivers/net/phy/phylink.o: in function `phylink_phy_change':

Kconfig warnings: (for reference only)
   WARNING: unmet direct dependencies detected for USB_PHY
   Depends on [n]: USB_SUPPORT [=n]
   Selected by [y]:
   - GKI_HIDDEN_USB_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for PHYLINK
   Depends on [n]: NETDEVICES [=n]
   Selected by [y]:
   - GKI_HIDDEN_ETHERNET_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for CAN_RX_OFFLOAD
   Depends on [n]: NETDEVICES [=n] && CAN_DEV [=n] && CAN_NETLINK [=n]
   Selected by [y]:
   - GKI_HIDDEN_MCP251XFD_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for DIMLIB
   Depends on [n]: NET [=n]
   Selected by [y]:
   - GKI_HIDDEN_VIRTUAL_CONFIGS [=y]


vim +2585 drivers/net/phy/phylink.c

b79fbd86c849187 Russell King (Oracle  2025-10-23  2581) 
dc1a2a9ce5b2c80 Russell King (Oracle  2025-10-23  2582) static bool phylink_phy_pm_speed_ctrl(struct phylink *pl)
dc1a2a9ce5b2c80 Russell King (Oracle  2025-10-23  2583) {
dc1a2a9ce5b2c80 Russell King (Oracle  2025-10-23  2584) 	return pl->config->wol_phy_speed_ctrl && !pl->wolopts_mac &&
dc1a2a9ce5b2c80 Russell King (Oracle  2025-10-23 @2585) 	       pl->phydev && phy_may_wakeup(pl->phydev);
dc1a2a9ce5b2c80 Russell King (Oracle  2025-10-23  2586) }
dc1a2a9ce5b2c80 Russell King (Oracle  2025-10-23  2587) 

:::::: The code at line 2585 was first introduced by commit
:::::: dc1a2a9ce5b2c80e02115ff6fb29b726ad9d7777 net: phylink: add phylink managed wake-on-lan PHY speed control

:::::: TO: Russell King (Oracle) <rmk+kernel@armlinux.org.uk>
:::::: CC: Jakub Kicinski <kuba@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
