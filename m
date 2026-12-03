Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796297764;
	b=Opbgz3B4N6DnWCrVlfJIJqFgrFGTbdbzWlegEGPF54ub4bUpGyDUflgPmnqYYItkveXk
	 oHQH1I1fyEtWN5+LWpNgLic6Fa+0Js0FxNJj92x/dg5WtzCKvKELQ7f/6eu5cjDtLR5GX
	 86Yoj/MCUzTIbeYQ0biLqGJNCSg9WRL8hmluaI07SKALEuFuVJYOR20qTykHozUnKQRtQ
	 WUlGPDmqosgiI5oaM8afzl1o0dr4uxhJDJbI/uURPQLH/n9aVOheLrD6YHMlzx2+F9qkJ
	 aAG4U8tddEP3P2I2CbP3pj5IWdKxXyEHA7msg/+UZsLe3dg6ks1PIZ4qAusixeMUr6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297764;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Xp+nTS2QpmM5pkzR4sUDvr3cB1DRlzfH3oTE2AmtCTA=;
	b=IfBB+3fWFhfztApM6gz7cYp/R9E3/4/vXiSUcRbiCToB+H471Gsrs29d8cPVoj2KaZmc
	 eucVHllYMQ5wPW3AFM0Gv34TXlGJYHwK0P32O2Wc6mJp7eL8pnP1PsYeMHPxxtkrv6W1X
	 nlkckrAC/V+UJn+0gkUzMK2ih+3EZfrPAMwJd+pMw0Gv1Wwhsfv0yRXHw+Xj6/GPO+mYw
	 5XMXhvGpU4IA7WwDM5O5C/oDKM4mRFc1SNeEFjQ73yPWJT9Ll+krq+JPxlG8P2lRanhoZ
	 6UL6TjRv47I4HvrqnHfwafXPlTNhqghwxtdmqdOwocjdK8I8BYwkygRjWjPSuQWPxYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XfVWM61q;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82F7E606A334
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 11:36:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82F7E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XfVWM61q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796297763; x=1827833763;
  h=date:from:to:cc:subject:message-id;
  bh=Xp+nTS2QpmM5pkzR4sUDvr3cB1DRlzfH3oTE2AmtCTA=;
  b=XfVWM61qSr/IOk2fo0Ocpm4sgFx9HAcZlXqXSyWnoDUiZV1jwNrM+KdI
   eZWY5u8QAWLxrqk8b6lTP7vOzaiUNQvnoZDFGvN4IiGSC5UjSikJL6Orp
   b4Obsfl6eyHdBBG8VlQlES16XXIF2epv/5PW1z8k4CneBhxznR/tJUYHJ
   CbsD+Gj7DGNxEozxIsicADtVEoCyOAYByevlkUnaKuUNdAu0r28HGSyCq
   83kehTesURipvvc1+L1mKDaM+bjfUl57JjiO8JlGDSf4It3QuvWDiyybp
   NqVNBwLpmGgikMav6SWY5y0lQp1cRC9sv0DAoFuI9gq2lJxxj1M2yfWCZ
   Q==;
X-CSE-ConnectionGUID: BnNJbYYqR06VMfQJv2X2zQ==
X-CSE-MsgGUID: R3ud5FIaSfmb+cUopnsLbw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5226803"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5226803"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 03:36:02 -0800
X-CSE-ConnectionGUID: m8NqjR+dTxWk6mcAkfdsQQ==
X-CSE-MsgGUID: +Mi89suJQgK0Y2oNhtfLFw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="14342311"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 03 Dec 2026 03:36:00 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ56U-000000003iJ-2KAg;
	Thu, 03 Dec 2026 11:35:58 +0000
Date: Thu, 03 Dec 2026 12:35:20 +0100
From: kernel test robot <lkp@intel.com>
To: Johan Hovold <johan@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Thomas Gleixner <tglx@linutronix.de>,
 Florian Fainelli <florian.fainelli@broadcom.com>
Subject: drivers/irqchip/irq-brcmstb-l2.c:273:1: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261203123403.ttOSkeT5-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Johan,

First bad commit (maybe != root cause):

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: 1230fbb225abf3f04c64697c6b0f8dfb473b3790 irqchip: Enable compile testing of Broadcom drivers
date:   1 year, 2 months ago
config: parisc-randconfig-r2307-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203123403.ttOSkeT5-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 9.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203123403.ttOSkeT5-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 1230fbb225ab ("irqchip: Enable compile testing of Broadcom drivers")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203123403.ttOSkeT5-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   drivers/irqchip/irq-brcmstb-l2.c:95:13: sparse: sparse: context imbalance in '__brcmstb_l2_intc_suspend' - wrong count at exit
   drivers/irqchip/irq-brcmstb-l2.c:123:13: sparse: sparse: context imbalance in 'brcmstb_l2_intc_resume' - wrong count at exit
>> drivers/irqchip/irq-brcmstb-l2.c:273:1: sparse: sparse: Initializer entry defined twice
   drivers/irqchip/irq-brcmstb-l2.c:274:1: sparse:   also defined here
--
>> drivers/irqchip/irq-bcm7038-l1.c:457:1: sparse: sparse: Initializer entry defined twice
   drivers/irqchip/irq-bcm7038-l1.c:458:1: sparse:   also defined here
--
   drivers/irqchip/irq-bcm7120-l2.c:187:38: sparse: sparse: cast removes address space '__iomem' of expression
   drivers/irqchip/irq-bcm7120-l2.c:187:38: sparse: sparse: cast removes address space '__iomem' of expression
   drivers/irqchip/irq-bcm7120-l2.c:187:38: sparse: sparse: cast removes address space '__iomem' of expression
   drivers/irqchip/irq-bcm7120-l2.c:187:38: sparse: sparse: cast removes address space '__iomem' of expression
   drivers/irqchip/irq-bcm7120-l2.c:64:9: sparse: sparse: context imbalance in 'bcm7120_l2_intc_irq_handle' - different lock contexts for basic block
   drivers/irqchip/irq-bcm7120-l2.c:83:13: sparse: sparse: context imbalance in 'bcm7120_l2_intc_suspend' - wrong count at exit
   drivers/irqchip/irq-bcm7120-l2.c:93:13: sparse: sparse: context imbalance in 'bcm7120_l2_intc_resume' - wrong count at exit
>> drivers/irqchip/irq-bcm7120-l2.c:345:1: sparse: sparse: Initializer entry defined twice
   drivers/irqchip/irq-bcm7120-l2.c:346:1: sparse:   also defined here

vim +273 drivers/irqchip/irq-brcmstb-l2.c

51d9db5c8fbbed Florian Fainelli 2021-10-20  268  
51d9db5c8fbbed Florian Fainelli 2021-10-20  269  IRQCHIP_PLATFORM_DRIVER_BEGIN(brcmstb_l2)
1e3e330c07076a Johan Hovold     2025-10-13  270  IRQCHIP_MATCH("brcm,l2-intc", brcmstb_l2_edge_intc_probe)
1e3e330c07076a Johan Hovold     2025-10-13  271  IRQCHIP_MATCH("brcm,hif-spi-l2-intc", brcmstb_l2_edge_intc_probe)
1e3e330c07076a Johan Hovold     2025-10-13  272  IRQCHIP_MATCH("brcm,upg-aux-aon-l2-intc", brcmstb_l2_edge_intc_probe)
1e3e330c07076a Johan Hovold     2025-10-13 @273  IRQCHIP_MATCH("brcm,bcm7271-l2-intc", brcmstb_l2_lvl_intc_probe)

:::::: The code at line 273 was first introduced by commit
:::::: 1e3e330c07076a0582385bbea029c9cc918fa30d irqchip: Pass platform device to platform drivers

:::::: TO: Johan Hovold <johan@kernel.org>
:::::: CC: Thomas Gleixner <tglx@linutronix.de>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
