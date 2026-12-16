Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412544;
	b=4uZqhAFL7WfoAX4DzZTXTXXT/4EClJ7jpRoS0j0eCAwvoLxfHCpvO9VFCoHsKz5fKiCQ
	 BufDRDBFIgMFKzkj2oZXJr8uqQMguvRMH9oNgCTmNnJr02u0uuwin1/tx9xCD4BO3oTK3
	 1LUm48z7Ztjvt1JHJcV6hpzuPPXIRDZmoNmweciHQfyVPRboB5Izy3E4H3pC/GNRU8UW5
	 VM0V1yYQ85sYoybfdXQ1hEA6+PatvOG01IMnpxUe2TPDq2rtrjnZlpQsyhu1JksdBCQM0
	 jnOODuyjdWrcHfWuj+pAi3g/BGV0ZSIMg2gAFTrdkbq1TmClm4H8KiY8DQ6NOpjWN1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412544;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=MtCOs+HBQ4xztc50VYEXbQ5SDRtmmK2cZeBbXuy8bfg=;
	b=yB44enUVNyf+LvchE89q0+BoQ5/IFYQ+PD506/Zcr4T/dRpy7ijoVcvnTlbL/kyTtW4A
	 zmVYoyrs21uQ9mtzR+ZyYxSOE9dgk+qgYyU4pOZnd1ag1cFzdoxG4QPVh2t32AutsB1za
	 0G6htY1h/Foijow9ja1AxViYK0sMy6yR3Lj/krS2qWaGVRXHAX43TNlkG8FC0ON4LdrGe
	 KzmtCpQcNcYhOyhzjDSOg0tA8wk/37UvPNqwHkqVvFWO78ib3CMK0KT97S4e9QItsbTTs
	 plrGulB+DsmDyZrvwsOQf/Z/57DfnXRsuwJWPZfW/8JyjK0B4F+wbY+h+ufJ6OOH5Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LmCVeT1F;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57516606A320
	for <oe-kbuild-all@lists.linux.dev>; Wed, 16 Dec 2026 09:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57516606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LmCVeT1F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797412544; x=1828948544;
  h=date:from:to:cc:subject:message-id;
  bh=MtCOs+HBQ4xztc50VYEXbQ5SDRtmmK2cZeBbXuy8bfg=;
  b=LmCVeT1FRlfNqgUOs9dCBNOkbXW/kw+qIqtQ++2TpfnaExoaY2FQakgm
   LDnYnZS3yNL8qCi3rJ/j21pVdRsn268CsJ7ttSGkuwhdkiAFLfbaEi531
   ndhZuqktOHHiww8Y8De261zgANHXePrAhTgRY56n+JSJXh+y/gJdXDLqj
   oOM3r4jJ8Da5duA+xhqPUCc1MUnHFechw1i4wKEdicT3iyTfmEb8NXuaF
   hC0TRUb241jZOufLBQtN7RZJnkTKJGHmUGWyjPvs5vj1ZFd8YmlJg7xLT
   WWW7UmE8I7MSHCa8nfPQBqmCQVO+1NBZlxfB/NJRbwadUCmLlzdZbB3yD
   w==;
X-CSE-ConnectionGUID: msx5iElrSJi3FvaZvyCeVg==
X-CSE-MsgGUID: xTBnklQsSZqsiT15AWN2FQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6530433"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6530433"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 01:15:43 -0800
X-CSE-ConnectionGUID: f2KSfidEQUaR3Tq6cgf/AA==
X-CSE-MsgGUID: zfLxqAWBSeaRwVdA3t750Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="8817834"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 16 Dec 2026 01:15:41 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdl6o-000000003dp-2kZv;
	Wed, 16 Dec 2026 09:15:38 +0000
Date: Wed, 16 Dec 2026 10:15:06 +0100
From: kernel test robot <lkp@intel.com>
To: Imre Kaloz <kaloz@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Subject: [linux-next:master 18384/21353]
 arch/mips/pci/pci-xtalk-bridge.c:1038:44: sparse: sparse: incorrect type in
 argument 1 (different address spaces)
Message-ID: <20261216100507.KuOM79YV-lkp@intel.com>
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
head:   25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
commit: de9093e79b09b90fa6864cd29eb134a7ed596d7d [18384/21353] MIPS: SGI-IP27: pick the bridge DMA address form by mask
config: mips-randconfig-r2311-20261215 (https://download.01.org/0day-ci/archive/20261216/20261216100507.KuOM79YV-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216100507.KuOM79YV-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216100507.KuOM79YV-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   arch/mips/pci/pci-xtalk-bridge.c:188:9: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got unsigned int * @@
   arch/mips/pci/pci-xtalk-bridge.c:188:9: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/pci/pci-xtalk-bridge.c:188:9: sparse:     got unsigned int *
   arch/mips/pci/pci-xtalk-bridge.c:188:9: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got unsigned int * @@
   arch/mips/pci/pci-xtalk-bridge.c:188:9: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/pci/pci-xtalk-bridge.c:188:9: sparse:     got unsigned int *
   arch/mips/pci/pci-xtalk-bridge.c:189:9: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got unsigned int volatile * @@
   arch/mips/pci/pci-xtalk-bridge.c:189:9: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/pci/pci-xtalk-bridge.c:189:9: sparse:     got unsigned int volatile *
   arch/mips/pci/pci-xtalk-bridge.c:267:9: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got unsigned int * @@
   arch/mips/pci/pci-xtalk-bridge.c:267:9: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/pci/pci-xtalk-bridge.c:267:9: sparse:     got unsigned int *
   arch/mips/pci/pci-xtalk-bridge.c:343:9: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got unsigned int volatile * @@
   arch/mips/pci/pci-xtalk-bridge.c:343:9: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/pci/pci-xtalk-bridge.c:343:9: sparse:     got unsigned int volatile *
   arch/mips/pci/pci-xtalk-bridge.c:360:9: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got unsigned int * @@
   arch/mips/pci/pci-xtalk-bridge.c:360:9: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/pci/pci-xtalk-bridge.c:360:9: sparse:     got unsigned int *
   arch/mips/pci/pci-xtalk-bridge.c:386:9: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got unsigned int volatile * @@
   arch/mips/pci/pci-xtalk-bridge.c:386:9: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/pci/pci-xtalk-bridge.c:386:9: sparse:     got unsigned int volatile *
   arch/mips/pci/pci-xtalk-bridge.c:444:17: sparse: sparse: symbol 'bridge_irq_chip' was not declared. Should it be static?
   arch/mips/pci/pci-xtalk-bridge.c:499:9: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got unsigned int * @@
   arch/mips/pci/pci-xtalk-bridge.c:499:9: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/pci/pci-xtalk-bridge.c:499:9: sparse:     got unsigned int *
   arch/mips/pci/pci-xtalk-bridge.c:502:9: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got unsigned int * @@
   arch/mips/pci/pci-xtalk-bridge.c:502:9: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/pci/pci-xtalk-bridge.c:502:9: sparse:     got unsigned int *
   arch/mips/pci/pci-xtalk-bridge.c:502:9: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got unsigned int * @@
   arch/mips/pci/pci-xtalk-bridge.c:502:9: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/pci/pci-xtalk-bridge.c:502:9: sparse:     got unsigned int *
   arch/mips/pci/pci-xtalk-bridge.c:503:9: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got unsigned int * @@
   arch/mips/pci/pci-xtalk-bridge.c:503:9: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/pci/pci-xtalk-bridge.c:503:9: sparse:     got unsigned int *
   arch/mips/pci/pci-xtalk-bridge.c:503:9: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got unsigned int * @@
   arch/mips/pci/pci-xtalk-bridge.c:503:9: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/pci/pci-xtalk-bridge.c:503:9: sparse:     got unsigned int *
   arch/mips/pci/pci-xtalk-bridge.c:512:9: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got unsigned int * @@
   arch/mips/pci/pci-xtalk-bridge.c:512:9: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/pci/pci-xtalk-bridge.c:512:9: sparse:     got unsigned int *
   arch/mips/pci/pci-xtalk-bridge.c:512:9: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got unsigned int * @@
   arch/mips/pci/pci-xtalk-bridge.c:512:9: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/pci/pci-xtalk-bridge.c:512:9: sparse:     got unsigned int *
   arch/mips/pci/pci-xtalk-bridge.c:518:18: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got unsigned int * @@
   arch/mips/pci/pci-xtalk-bridge.c:518:18: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/pci/pci-xtalk-bridge.c:518:18: sparse:     got unsigned int *
   arch/mips/pci/pci-xtalk-bridge.c:521:9: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got unsigned int * @@
   arch/mips/pci/pci-xtalk-bridge.c:521:9: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/pci/pci-xtalk-bridge.c:521:9: sparse:     got unsigned int *
   arch/mips/pci/pci-xtalk-bridge.c:523:9: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got unsigned int volatile * @@
   arch/mips/pci/pci-xtalk-bridge.c:523:9: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/pci/pci-xtalk-bridge.c:523:9: sparse:     got unsigned int volatile *
   arch/mips/pci/pci-xtalk-bridge.c:532:9: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got unsigned int * @@
   arch/mips/pci/pci-xtalk-bridge.c:532:9: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/pci/pci-xtalk-bridge.c:532:9: sparse:     got unsigned int *
   arch/mips/pci/pci-xtalk-bridge.c:532:9: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got unsigned int * @@
   arch/mips/pci/pci-xtalk-bridge.c:532:9: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/pci/pci-xtalk-bridge.c:532:9: sparse:     got unsigned int *
   arch/mips/pci/pci-xtalk-bridge.c:533:9: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got unsigned int volatile * @@
   arch/mips/pci/pci-xtalk-bridge.c:533:9: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/pci/pci-xtalk-bridge.c:533:9: sparse:     got unsigned int volatile *
   arch/mips/pci/pci-xtalk-bridge.c:819:18: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got unsigned int * @@
   arch/mips/pci/pci-xtalk-bridge.c:819:18: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/pci/pci-xtalk-bridge.c:819:18: sparse:     got unsigned int *
   arch/mips/pci/pci-xtalk-bridge.c:824:9: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got unsigned int * @@
   arch/mips/pci/pci-xtalk-bridge.c:824:9: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/pci/pci-xtalk-bridge.c:824:9: sparse:     got unsigned int *
   arch/mips/pci/pci-xtalk-bridge.c:825:9: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got unsigned int volatile * @@
   arch/mips/pci/pci-xtalk-bridge.c:825:9: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/pci/pci-xtalk-bridge.c:825:9: sparse:     got unsigned int volatile *
   arch/mips/pci/pci-xtalk-bridge.c:855:23: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got unsigned int * @@
   arch/mips/pci/pci-xtalk-bridge.c:855:23: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/pci/pci-xtalk-bridge.c:855:23: sparse:     got unsigned int *
>> arch/mips/pci/pci-xtalk-bridge.c:1038:44: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got void * @@
   arch/mips/pci/pci-xtalk-bridge.c:1038:44: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/pci/pci-xtalk-bridge.c:1038:44: sparse:     got void *
   arch/mips/pci/pci-xtalk-bridge.c:1045:9: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got unsigned int * @@
   arch/mips/pci/pci-xtalk-bridge.c:1045:9: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/pci/pci-xtalk-bridge.c:1045:9: sparse:     got unsigned int *
   arch/mips/pci/pci-xtalk-bridge.c:1050:9: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got unsigned int * @@
   arch/mips/pci/pci-xtalk-bridge.c:1050:9: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/pci/pci-xtalk-bridge.c:1050:9: sparse:     got unsigned int *
   arch/mips/pci/pci-xtalk-bridge.c:1055:9: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got unsigned int volatile * @@
   arch/mips/pci/pci-xtalk-bridge.c:1055:9: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/pci/pci-xtalk-bridge.c:1055:9: sparse:     got unsigned int volatile *
   arch/mips/pci/pci-xtalk-bridge.c:1055:9: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got unsigned int volatile * @@
   arch/mips/pci/pci-xtalk-bridge.c:1055:9: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/pci/pci-xtalk-bridge.c:1055:9: sparse:     got unsigned int volatile *
   arch/mips/pci/pci-xtalk-bridge.c:1060:9: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got unsigned int volatile * @@
   arch/mips/pci/pci-xtalk-bridge.c:1060:9: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/pci/pci-xtalk-bridge.c:1060:9: sparse:     got unsigned int volatile *
   arch/mips/pci/pci-xtalk-bridge.c:1060:9: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got unsigned int volatile * @@
   arch/mips/pci/pci-xtalk-bridge.c:1060:9: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/pci/pci-xtalk-bridge.c:1060:9: sparse:     got unsigned int volatile *
   arch/mips/pci/pci-xtalk-bridge.c:1067:9: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got unsigned int volatile * @@
   arch/mips/pci/pci-xtalk-bridge.c:1067:9: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/pci/pci-xtalk-bridge.c:1067:9: sparse:     got unsigned int volatile *
   arch/mips/pci/pci-xtalk-bridge.c:1069:9: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got unsigned int volatile * @@
   arch/mips/pci/pci-xtalk-bridge.c:1069:9: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/pci/pci-xtalk-bridge.c:1069:9: sparse:     got unsigned int volatile *
   arch/mips/pci/pci-xtalk-bridge.c:1070:9: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got unsigned int * @@
   arch/mips/pci/pci-xtalk-bridge.c:1070:9: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/pci/pci-xtalk-bridge.c:1070:9: sparse:     got unsigned int *
   arch/mips/pci/pci-xtalk-bridge.c:1071:9: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got unsigned int * @@
   arch/mips/pci/pci-xtalk-bridge.c:1071:9: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/pci/pci-xtalk-bridge.c:1071:9: sparse:     got unsigned int *
   arch/mips/pci/pci-xtalk-bridge.c:1074:17: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got unsigned int * @@
   arch/mips/pci/pci-xtalk-bridge.c:1074:17: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/pci/pci-xtalk-bridge.c:1074:17: sparse:     got unsigned int *
   arch/mips/pci/pci-xtalk-bridge.c:1074:17: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void volatile [noderef] __iomem *mem @@     got unsigned int * @@
   arch/mips/pci/pci-xtalk-bridge.c:1074:17: sparse:     expected void volatile [noderef] __iomem *mem
   arch/mips/pci/pci-xtalk-bridge.c:1074:17: sparse:     got unsigned int *
   arch/mips/pci/pci-xtalk-bridge.c:1081:9: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected void const volatile [noderef] __iomem *mem @@     got unsigned int volatile * @@
   arch/mips/pci/pci-xtalk-bridge.c:1081:9: sparse:     expected void const volatile [noderef] __iomem *mem
   arch/mips/pci/pci-xtalk-bridge.c:1081:9: sparse:     got unsigned int volatile *

vim +1038 arch/mips/pci/pci-xtalk-bridge.c

   970	
   971	static int bridge_probe(struct platform_device *pdev)
   972	{
   973		struct xtalk_bridge_platform_data *bd = dev_get_platdata(&pdev->dev);
   974		struct device *dev = &pdev->dev;
   975		struct bridge_controller *bc;
   976		struct pci_host_bridge *host;
   977		struct irq_domain *domain, *parent;
   978		struct fwnode_handle *fn;
   979		struct pci_dev *pcidev;
   980		unsigned long busy = 0;
   981		char partnum[26];
   982		int slot;
   983		int err;
   984	
   985		/* get part number from one wire prom */
   986		if (bridge_get_partnum(virt_to_phys((void *)bd->bridge_addr), partnum))
   987			return -EPROBE_DEFER; /* not available yet */
   988	
   989		parent = irq_get_default_domain();
   990		if (!parent)
   991			return -ENODEV;
   992		fn = irq_domain_alloc_named_fwnode("BRIDGE");
   993		if (!fn)
   994			return -ENOMEM;
   995		domain = irq_domain_create_hierarchy(parent, 0, 8, fn,
   996						     &bridge_domain_ops, NULL);
   997		if (!domain) {
   998			irq_domain_free_fwnode(fn);
   999			return -ENOMEM;
  1000		}
  1001	
  1002		pci_set_flags(PCI_PROBE_ONLY);
  1003	
  1004		host = devm_pci_alloc_host_bridge(dev, sizeof(*bc));
  1005		if (!host) {
  1006			err = -ENOMEM;
  1007			goto err_remove_domain;
  1008		}
  1009	
  1010		bc = pci_host_bridge_priv(host);
  1011	
  1012		bc->busn.name		= "Bridge PCI busn";
  1013		bc->busn.start		= 0;
  1014		bc->busn.end		= 0xff;
  1015		bc->busn.flags		= IORESOURCE_BUS;
  1016	
  1017		bc->domain		= domain;
  1018	
  1019		pci_add_resource_offset(&host->windows, &bd->mem, bd->mem_offset);
  1020		pci_add_resource_offset(&host->windows, &bd->io, bd->io_offset);
  1021		pci_add_resource(&host->windows, &bc->busn);
  1022	
  1023		err = devm_request_pci_bus_resources(dev, &host->windows);
  1024		if (err < 0)
  1025			goto err_free_resource;
  1026	
  1027		bc->nasid = bd->nasid;
  1028	
  1029		bc->baddr = (u64)bd->masterwid << 60 | PCI64_ATTR_BAR;
  1030		bc->base = (struct bridge_regs *)bd->bridge_addr;
  1031		bc->intr_addr = bd->intr_addr;
  1032		bc->cpu_intr_offset = bd->cpu_intr_offset;
  1033		bc->is_xbridge = bd->is_xbridge;
  1034		bc->is_pic = bd->is_pic;
  1035		if (bc->is_pic) {
  1036			unsigned long stat = (unsigned long)&bc->base->b_wid_stat;
  1037	
> 1038			bc->is_pcix = __raw_readq((void *)(stat & ~7UL)) &
  1039				      PIC_STAT_PCIX_ACTIVE;
  1040		}
  1041	
  1042		/*
  1043		 * Clear all pending interrupts.
  1044		 */
  1045		bridge_write(bc, b_int_rst_stat, BRIDGE_IRR_ALL_CLR);
  1046	
  1047		/*
  1048		 * Until otherwise set up, assume all interrupts are from slot 0
  1049		 */
  1050		bridge_write(bc, b_int_device, 0x0);
  1051	
  1052		/*
  1053		 * disable swapping for big windows
  1054		 */
  1055		bridge_clr(bc, b_wid_control,
  1056			   BRIDGE_CTRL_IO_SWAP | BRIDGE_CTRL_MEM_SWAP);
  1057	#ifdef CONFIG_PAGE_SIZE_4KB
  1058		bridge_clr(bc, b_wid_control, BRIDGE_CTRL_PAGE_SIZE);
  1059	#else /* 16kB or larger */
  1060		bridge_set(bc, b_wid_control, BRIDGE_CTRL_PAGE_SIZE);
  1061	#endif
  1062	
  1063		/*
  1064		 * Hmm...  IRIX sets additional bits in the address which
  1065		 * are documented as reserved in the bridge docs.
  1066		 */
  1067		bridge_write(bc, b_wid_int_upper,
  1068			     ((bc->intr_addr >> 32) & 0xffff) | (bd->masterwid << 16));
  1069		bridge_write(bc, b_wid_int_lower, bc->intr_addr & 0xffffffff);
  1070		bridge_write(bc, b_dir_map, (bd->masterwid << 20));	/* DMA */
  1071		bridge_write(bc, b_int_enable, 0);
  1072	
  1073		for (slot = 0; slot < bridge_nslots(bc); slot++) {
  1074			bridge_set(bc, b_device[slot].reg, BRIDGE_DEV_SWAP_DIR);
  1075			bc->pci_int[slot][0] = -1;
  1076			bc->pci_int[slot][1] = -1;
  1077			/* default interrupt pin mapping */
  1078			bc->int_mapping[slot][0] = slot;
  1079			bc->int_mapping[slot][1] = slot ^ 4;
  1080		}
  1081		bridge_read(bc, b_wid_tflush);	  /* wait until Bridge PIO complete */
  1082	
  1083		bridge_setup_board(bc, partnum);
  1084	
  1085		host->dev.parent = dev;
  1086		host->sysdata = bc;
  1087		host->busnr = 0;
  1088		host->ops = &bridge_pci_ops;
  1089		host->map_irq = bridge_map_irq;
  1090		host->swizzle_irq = pci_common_swizzle;
  1091	
  1092		err = pci_scan_root_bus_bridge(host);
  1093		if (err < 0)
  1094			goto err_free_resource;
  1095	
  1096		pci_bus_claim_resources(host->bus);
  1097		list_for_each_entry(pcidev, &host->bus->devices, bus_list)
  1098			__set_bit(PCI_SLOT(pcidev->devfn), &busy);
  1099		bridge_release_unreached(bc, bd, host->bus);
  1100		for (slot = 0; slot < bridge_nslots(bc); slot++)
  1101			bridge_setup_slot(bc, bd, dev, host->bus, slot, &busy);
  1102		pci_bus_add_devices(host->bus);
  1103	
  1104		platform_set_drvdata(pdev, host->bus);
  1105	
  1106		return 0;
  1107	
  1108	err_free_resource:
  1109		pci_free_resource_list(&host->windows);
  1110	err_remove_domain:
  1111		irq_domain_remove(domain);
  1112		irq_domain_free_fwnode(fn);
  1113		return err;
  1114	}
  1115	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
