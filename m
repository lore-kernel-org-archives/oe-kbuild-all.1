Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486289;
	b=kYIwv5ksZb8AjfhtkNL6TNsN/PsDaDG7FmFIpAGcbWFXR0qKLiR2S8RIG1YS0YgGgMz9
	 qmi8fxDZEGO071ZEMjSC9ETI9pU09kimnEiN96JusXChfmDwvCQNV+gKF+zcAsmfxcSk/
	 kLRmQBpRYzZ0ApiuTXrpkrvTbZHAxT2vjfrbGvxdJ62WJzau4uxCKLEgzEmL23vFRxXYi
	 kxh1Grswf4HVEfJhxe01N7ZLnx/Am5hyzpHA2d+V5QL57RK8OQG2ZiOEeAh0PoHYDtDB/
	 Toax5eVUSWNAqFDyTzZqN6+lk9/YRlWHG7nmX2H1fFfDX9dU1gKYfduDUaLGbwKT8/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486289;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ISrOMraPKiVmfpog2wpEIKWzPLjxRQNTDniGuBLyIto=;
	b=syPPOymi/+lSXMLains5QTNMr2jlJzt/xiQEqfIXcoHMBtddH5H9ssWm1QFhGCc+xWmh
	 gtnkRgV72f1ILapxMAimcfZbLfQerDHTIqlxYowHSTb4lih/qHlNccwnDFGigwptuU3+5
	 z4ux4aqOo7Pstbxt9lWS+1UUvANc2IODwLUUub1njeU8cuyEnbg34ePCZZAA0S/oBDXIS
	 sltdYaGCIRVSr0OsDfQTR13fxT2um+3HseDtS8dDOdZ6N1lHpbymKbHDCa66yqVGOB9m1
	 0N5hCgMCqcKl4kCBRf3caCgFFnyrp+QLKSCeOkhThRdvn0YqcrnFAKw837rHpUv9d0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dN9tUKyP;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3731B606A31D
	for <oe-kbuild-all@lists.linux.dev>; Thu, 17 Dec 2026 05:44:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3731B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dN9tUKyP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797486290; x=1829022290;
  h=date:from:to:cc:subject:message-id;
  bh=ISrOMraPKiVmfpog2wpEIKWzPLjxRQNTDniGuBLyIto=;
  b=dN9tUKyP939BKMYWTUojsfGix38DbuItvMGGcUB0N3m1StNuSn2iGTf2
   dTxhhdEvF7Up4LYpSnVlJ6lgjUP2YwttfWxVelDrKICwQg2gkeTcm8cbc
   7CQHyAaIjsi1GyYVNgn5Al6ybpHrYyaFag+2QfgSEnaMHMNout8HbHQ6W
   7S4/2Hi9vEb8Qi1Ypv2veV9rGYTGbp4dOyGl/58vGeUkoAUR7flcskLmQ
   iYMt8RHCu+WxAfMaloC9BxyCbreOFj9Nj1lrDbDpxEVqJUj3WTx0uco7Y
   3eXBjBLw73iOZTJZdHu1t9rMvjacF5KwVrgVUeha/FgqJZzbQwZIDiUaj
   g==;
X-CSE-ConnectionGUID: kepDjF63RgmQI8tgwXhO7g==
X-CSE-MsgGUID: lZnYxboPShmyls948YiG+w==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6493051"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6493051"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 21:44:49 -0800
X-CSE-ConnectionGUID: av96v4VrQKOoWZxFpBsvoA==
X-CSE-MsgGUID: UjN8sEhMSl6O4QfdZxZKDw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17523408"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 16 Dec 2026 21:44:47 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xe4IG-00000000433-35Xr;
	Thu, 17 Dec 2026 05:44:44 +0000
Date: Thu, 17 Dec 2026 06:44:03 +0100
From: kernel test robot <lkp@intel.com>
To: Imre Kaloz <kaloz@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Subject: [linux-next:master 18347/22156]
 arch/mips/pci/pci-xtalk-bridge.c:430:54: sparse: sparse: incorrect type in
 argument 2 (different address spaces)
Message-ID: <20261217063517.hmugzSnf-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   7689e5ba871e9f586cf016f475187f3a31f645bd
commit: f60035205b309816216ffec2d603d17894aa38e0 [18347/22156] MIPS: PCI: xtalk-bridge: match PIC's register-level differences
config: mips-randconfig-r2311-20261215 (https://download.01.org/0day-ci/archive/20261217/20261217063517.hmugzSnf-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261217/20261217063517.hmugzSnf-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261217063517.hmugzSnf-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> arch/mips/pci/pci-xtalk-bridge.c:430:54: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got void *addr @@
   arch/mips/pci/pci-xtalk-bridge.c:430:54: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/pci/pci-xtalk-bridge.c:430:54: sparse:     got void *addr
   arch/mips/pci/pci-xtalk-bridge.c:471:17: sparse: sparse: symbol 'bridge_irq_chip' was not declared. Should it be static?
   arch/mips/pci/pci-xtalk-bridge.c:1064:44: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void * @@
   arch/mips/pci/pci-xtalk-bridge.c:1064:44: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/pci/pci-xtalk-bridge.c:1064:44: sparse:     got void *
>> arch/mips/pci/pci-xtalk-bridge.c:1095:42: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void *ctrl64 @@
   arch/mips/pci/pci-xtalk-bridge.c:1095:42: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/pci/pci-xtalk-bridge.c:1095:42: sparse:     got void *ctrl64
>> arch/mips/pci/pci-xtalk-bridge.c:1097:30: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got void *ctrl64 @@
   arch/mips/pci/pci-xtalk-bridge.c:1097:30: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/pci/pci-xtalk-bridge.c:1097:30: sparse:     got void *ctrl64
>> arch/mips/pci/pci-xtalk-bridge.c:1101:75: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got unsigned char [usertype] * @@
   arch/mips/pci/pci-xtalk-bridge.c:1101:75: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/pci/pci-xtalk-bridge.c:1101:75: sparse:     got unsigned char [usertype] *
   arch/mips/pci/pci-xtalk-bridge.c:1102:75: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got unsigned char [usertype] * @@
   arch/mips/pci/pci-xtalk-bridge.c:1102:75: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/pci/pci-xtalk-bridge.c:1102:75: sparse:     got unsigned char [usertype] *
   arch/mips/pci/pci-xtalk-bridge.c:1103:76: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got unsigned char [usertype] * @@
   arch/mips/pci/pci-xtalk-bridge.c:1103:76: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/pci/pci-xtalk-bridge.c:1103:76: sparse:     got unsigned char [usertype] *
   arch/mips/pci/pci-xtalk-bridge.c: note: in included file:
   arch/mips/include/asm/pci/bridge.h:867:36: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got unsigned int volatile [usertype] *reg @@
   arch/mips/include/asm/pci/bridge.h:867:36: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:867:36: sparse:     got unsigned int volatile [usertype] *reg
   arch/mips/include/asm/pci/bridge.h:872:28: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:872:28: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:872:28: sparse:     got void *[assigned] dw
   arch/mips/include/asm/pci/bridge.h:883:35: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got unsigned int volatile [usertype] *reg @@
   arch/mips/include/asm/pci/bridge.h:883:35: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:883:35: sparse:     got unsigned int volatile [usertype] *reg
   arch/mips/include/asm/pci/bridge.h:890:27: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:890:27: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:890:27: sparse:     got void *[assigned] dw
   arch/mips/include/asm/pci/bridge.h:892:27: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:892:27: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:892:27: sparse:     got void *[assigned] dw
   arch/mips/include/asm/pci/bridge.h:867:36: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got unsigned int volatile [usertype] *reg @@
   arch/mips/include/asm/pci/bridge.h:867:36: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:867:36: sparse:     got unsigned int volatile [usertype] *reg
   arch/mips/include/asm/pci/bridge.h:872:28: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:872:28: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:872:28: sparse:     got void *[assigned] dw
   arch/mips/include/asm/pci/bridge.h:883:35: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got unsigned int volatile [usertype] *reg @@
   arch/mips/include/asm/pci/bridge.h:883:35: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:883:35: sparse:     got unsigned int volatile [usertype] *reg
   arch/mips/include/asm/pci/bridge.h:890:27: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:890:27: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:890:27: sparse:     got void *[assigned] dw
   arch/mips/include/asm/pci/bridge.h:892:27: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:892:27: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:892:27: sparse:     got void *[assigned] dw
   arch/mips/include/asm/pci/bridge.h:867:36: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got unsigned int volatile [usertype] *reg @@
   arch/mips/include/asm/pci/bridge.h:867:36: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:867:36: sparse:     got unsigned int volatile [usertype] *reg
   arch/mips/include/asm/pci/bridge.h:872:28: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:872:28: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:872:28: sparse:     got void *[assigned] dw
   arch/mips/include/asm/pci/bridge.h:883:35: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got unsigned int volatile [usertype] *reg @@
   arch/mips/include/asm/pci/bridge.h:883:35: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:883:35: sparse:     got unsigned int volatile [usertype] *reg
   arch/mips/include/asm/pci/bridge.h:890:27: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:890:27: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:890:27: sparse:     got void *[assigned] dw
   arch/mips/include/asm/pci/bridge.h:892:27: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:892:27: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:892:27: sparse:     got void *[assigned] dw
   arch/mips/include/asm/pci/bridge.h:867:36: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got unsigned int volatile [usertype] *reg @@
   arch/mips/include/asm/pci/bridge.h:867:36: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:867:36: sparse:     got unsigned int volatile [usertype] *reg
   arch/mips/include/asm/pci/bridge.h:872:28: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:872:28: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:872:28: sparse:     got void *[assigned] dw
   arch/mips/include/asm/pci/bridge.h:883:35: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got unsigned int volatile [usertype] *reg @@
   arch/mips/include/asm/pci/bridge.h:883:35: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:883:35: sparse:     got unsigned int volatile [usertype] *reg
   arch/mips/include/asm/pci/bridge.h:890:27: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:890:27: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:890:27: sparse:     got void *[assigned] dw
   arch/mips/include/asm/pci/bridge.h:892:27: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:892:27: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:892:27: sparse:     got void *[assigned] dw
   arch/mips/include/asm/pci/bridge.h:867:36: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got unsigned int volatile [usertype] *reg @@
   arch/mips/include/asm/pci/bridge.h:867:36: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:867:36: sparse:     got unsigned int volatile [usertype] *reg
   arch/mips/include/asm/pci/bridge.h:872:28: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:872:28: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:872:28: sparse:     got void *[assigned] dw
   arch/mips/include/asm/pci/bridge.h:883:35: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got unsigned int volatile [usertype] *reg @@
   arch/mips/include/asm/pci/bridge.h:883:35: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:883:35: sparse:     got unsigned int volatile [usertype] *reg
   arch/mips/include/asm/pci/bridge.h:890:27: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:890:27: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:890:27: sparse:     got void *[assigned] dw
   arch/mips/include/asm/pci/bridge.h:892:27: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:892:27: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:892:27: sparse:     got void *[assigned] dw
   arch/mips/include/asm/pci/bridge.h:867:36: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got unsigned int volatile [usertype] *reg @@
   arch/mips/include/asm/pci/bridge.h:867:36: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:867:36: sparse:     got unsigned int volatile [usertype] *reg
   arch/mips/include/asm/pci/bridge.h:872:28: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:872:28: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:872:28: sparse:     got void *[assigned] dw
   arch/mips/include/asm/pci/bridge.h:883:35: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got unsigned int volatile [usertype] *reg @@
   arch/mips/include/asm/pci/bridge.h:883:35: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:883:35: sparse:     got unsigned int volatile [usertype] *reg
   arch/mips/include/asm/pci/bridge.h:890:27: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:890:27: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:890:27: sparse:     got void *[assigned] dw
   arch/mips/include/asm/pci/bridge.h:892:27: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got void *[assigned] dw @@
   arch/mips/include/asm/pci/bridge.h:892:27: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/include/asm/pci/bridge.h:892:27: sparse:     got void *[assigned] dw
   arch/mips/include/asm/pci/bridge.h:867:36: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got unsigned int volatile [usertype] *reg @@

vim +430 arch/mips/pci/pci-xtalk-bridge.c

   414	
   415	/*
   416	 * PIC takes the full 48-bit XIO address here, source in bits 55:48, so
   417	 * it reaches a CPU at any offset from intr_addr.
   418	 */
   419	static void bridge_set_int_addr(struct bridge_irq_chip_data *data, int pin,
   420					int bit)
   421	{
   422		struct bridge_controller *bc = data->bc;
   423		u64 node = (u64)data->nasid << bc->intr_nasid_shift;
   424	
   425		if (bc->is_pic) {
   426			void *addr = &bc->base->b_int_addr[pin];
   427			u64 xio = (bc->intr_addr + node + data->intr_offset) &
   428				  ((1ULL << 48) - 1);
   429	
 > 430			__raw_writeq(((u64)bit << 48) | xio, addr);
   431		} else {
   432			bridge_write(bc, b_int_addr[pin].addr,
   433				     (((bc->intr_addr >> 30) & 0x30000) |
   434				      bit | (node >> 30)));
   435		}
   436	}
   437	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
