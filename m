Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798354607;
	b=rmPGGv8L6460pMH8+pzY79M1F8nTvu1dIyzVl9OCVmZ3X3HCwK/uBHQe5ETLOonUz+/i
	 O3G4Xte9hf60wJ+qQXepGcXNRg3dK4K3AOEJAPFLIidvCHtcCZS6bgj8BgXuWrdlLtm0J
	 j6uxept1IvgsMHewc0NTIacpDVIQLDeueWFSvn2O0j6J1+VllMCYU/g3KZs//fM3vzOOt
	 5ZdvdD3WZ/pdJSv/3ivUmQ+EUKJWOpqNf8LFNvKTfn5Cl4Ji7wFOyCGqTJZwkdM4Tcm5R
	 Z9ZNBzn0uj4VdJoVUUFT2ZzFY+Zzq5HpcSC6Nxo2ihjOL+5tNtgKuqfjIo9yZE74s2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798354607;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=gXR3loL/LAaAlt3C95oVi4DvNg2puE5jviA5gCO5RtA=;
	b=sU89XuLhQbcZBasF4QknBZHcEdC7Z2O3uJIz0mQIIy03C+MaOUomv31p+OFUM2fGAJFl
	 yYVAim7IGMDoMieWsSpLEq6426oatBLALAQDogZ5ADP0gznA9zWVZNNDqu+20fpaORGmK
	 qoXoDxWQvRXBrkZRGqqrzgEFmNikAP1C4YUHnlg1BGE7KcmmiMCgD6YkDPZa4bQY+6SSK
	 G/s+d7jx7hWYUczlJJt/UBrB9ezIUaIKR/hyY4/AGwuwcuHiw4kZC933glzVwoQcdvW+i
	 tq06/q+9zWP8e2GxH4HPVZgPpwCzMDCepdr6dHcVkCcN/s61GunQ3qTuov+2OsqjZVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="mwnxrW/+";
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7298E606A31A
	for <oe-kbuild-all@lists.linux.dev>; Sun, 27 Dec 2026 06:56:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7298E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mwnxrW/+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798354607; x=1829890607;
  h=date:from:to:cc:subject:message-id;
  bh=gXR3loL/LAaAlt3C95oVi4DvNg2puE5jviA5gCO5RtA=;
  b=mwnxrW/+9rQ7YGZOPf4Nu/HinAi8kEUHoirVmyhj6DTGviruidguRGR8
   +uOL7EDJHdy5AfVnrHS0f2fm/+XHIdRGHJy7vN7uhBsd+uHaRdZtwWtLe
   wBNeITp/soSqLcZcitkevZrGMDPvKuT11GSpzgmTUDcJzvS+ue0HuwQtM
   4RWs8BEI56zPcs8KEnt1bxzhWmOi/FJaN+VjMjXMcDFZg+ClgCUeQo3Jf
   rapn7GML+exaWjulrMLjxlZi2BTC6myB/hrHIePmJjkzaSK6s+EaaXlIr
   2bTqEzDFZS7Sjj8lPLw8RLsimV22EGguH1S+Ef8o7VVKthAilT7M0Oowd
   g==;
X-CSE-ConnectionGUID: nPhBBoBxS/S3QQvsRlY31g==
X-CSE-MsgGUID: 0os9+kprQcu/K0F5z0N29g==
X-IronPort-AV: E=McAfee;i="6800,10657,12007"; a="6936668"
X-IronPort-AV: E=Sophos;i="6.29,129,1794902400"; 
   d="scan'208";a="6936668"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 26 Dec 2026 22:56:46 -0800
X-CSE-ConnectionGUID: 35huu6fKQE6ow3AOPwPvuw==
X-CSE-MsgGUID: r8SgblfVQU6LEArvleiTrA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,129,1794902400"; 
   d="scan'208";a="16633800"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa002.fm.intel.com with ESMTP; 26 Dec 2026 22:56:45 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhiBO-000000003HP-2AFD;
	Sun, 27 Dec 2026 06:56:42 +0000
Date: Sun, 27 Dec 2026 07:55:52 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android17-6.18] ERROR: modpost:
 "register_fips140_lib_funcs" [crypto/fips140.ko] undefined!
Message-ID: <20261227074529.GDpmozoe-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Eric,

FYI, the error/warning still remains.

tree:   https://android.googlesource.com/kernel/common android17-6.18
head:   ec13286298246e7ad746b1265f91a7470855e948
commit: 672c5aa4f124939029d3c4b462be8b7f85bc03aa ANDROID: fips140: move lib override support into kconfig option
date:   9 months ago
config: arm64-randconfig-2200-20261227 (https://download.01.org/0day-ci/archive/20261227/20261227074529.GDpmozoe-lkp@intel.com/config)
compiler: clang version 21.1.6 (https://github.com/llvm/llvm-project a832a5222e489298337fbb5876f8dcaf072c5cca)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261227/20261227074529.GDpmozoe-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261227074529.GDpmozoe-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

WARNING: modpost: missing MODULE_DESCRIPTION() in crypto/fips140.o
>> ERROR: modpost: "register_fips140_lib_funcs" [crypto/fips140.ko] undefined!
ERROR: modpost: "devm_usb_get_phy" [drivers/power/supply/da9150-charger.ko] undefined!
ERROR: modpost: "devm_usb_get_phy" [drivers/power/supply/bq25890_charger.ko] undefined!
ERROR: modpost: "devm_usb_get_phy" [drivers/power/supply/bq256xx_charger.ko] undefined!
ERROR: modpost: "input_allocate_device" [sound/core/snd.ko] undefined!
ERROR: modpost: "input_set_capability" [sound/core/snd.ko] undefined!
ERROR: modpost: "input_free_device" [sound/core/snd.ko] undefined!
ERROR: modpost: "input_unregister_device" [sound/core/snd.ko] undefined!
ERROR: modpost: "input_register_device" [sound/core/snd.ko] undefined!
ERROR: modpost: "input_event" [sound/core/snd.ko] undefined!

Kconfig warnings: (for reference only)
   WARNING: unmet direct dependencies detected for USB_PHY
   Depends on [n]: USB_SUPPORT [=n]
   Selected by [y]:
   - GKI_HIDDEN_USB_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for PHYLINK
   Depends on [n]: NETDEVICES [=n]
   Selected by [y]:
   - GKI_HIDDEN_ETHERNET_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for VIDEO_V4L2_SUBDEV_API
   Depends on [n]: MEDIA_SUPPORT [=y] && VIDEO_DEV [=n] && MEDIA_CONTROLLER [=y]
   Selected by [y]:
   - GKI_HIDDEN_MEDIA_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for CAN_RX_OFFLOAD
   Depends on [n]: NETDEVICES [=n] && CAN_DEV [=n] && CAN_NETLINK [=n]
   Selected by [y]:
   - GKI_HIDDEN_MCP251XFD_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for WEXT_PROC
   Depends on [n]: NET [=y] && WIRELESS [=y] && PROC_FS [=n] && WEXT_CORE [=y]
   Selected by [y]:
   - GKI_LEGACY_WEXT_ALLCONFIG [=y]
   WARNING: unmet direct dependencies detected for PHY_PACKAGE
   Depends on [n]: NETDEVICES [=n] && PHYLIB [=n]
   Selected by [y]:
   - GKI_HIDDEN_PHY_CONFIGS [=y]
   WARNING: unmet direct dependencies detected for HVC_DRIVER
   Depends on [n]: TTY [=n]
   Selected by [y]:
   - GKI_HIDDEN_VIRTUAL_CONFIGS [=y]

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
