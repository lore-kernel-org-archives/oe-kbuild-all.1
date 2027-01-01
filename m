Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798792240;
	b=0cu57fzhpzBqnXonvWyKEOHVh4zgwddn42ap0rx7gWCIGLCniwgGtndq25cDBD1Pazh+
	 3FeE4biMdTxwax98jw96yv7Eg82Hm/pGu154ltS5MtGNCKGQfHJ35MlR6tqoTYdPSgy+G
	 u+tOFe7ziJqLYLTdcGk7NVfZglNo+v0+IwlIL26PVzbahrqONL1aiovC9P3C26Dtl0t/P
	 7/hSJtntGOhTDU4BeKGqZ8ttl6mKOMigi3mzzIxtia0j5AQUgFrau6dqZRQUIA+8D3SRh
	 ReLOi1y0n32OkSHqSGi3lTxpQf9sC7H2i4y4Ktq5PembrnLatgdSrfdhiQV1TK8RRYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798792240;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=hL226dxK6XIj+0DyW87JMpk3sW1pw8zg82KJynvnXsA=;
	b=rN/pL2B0X0aUP9yqCl2XRNMt0l2yKskzJ6X8652Xwqyd5bshKEcSPqrVxISWWEmAt2HK
	 OIRf5n7S9KM0OH+logVXC38n2qHkcLb2ZPm+8utUZcMDik0FP9bXdqSPMe4nqorFop4u3
	 bPKHKslLHUAATxKFi0MfuX8gVI0UgzGtIYJ9t41+8miJnys5w2MH8ViNJwj7r5tWfC/DV
	 /Gf9Ftn55enZBABvEIP17RWpP+TOiD06pbQyWFHGHHBmayz5GWLxCh2Lng+Q0hKp89fea
	 ikQLN+QLuXxGbxR88aooBtTUIzByH1iqxG6gzaxqeRk+KTndSz+WaQ73h3LIclS2+Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="ce22/H5Q";
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5294606A684
	for <oe-kbuild-all@lists.linux.dev>; Fri,  1 Jan 2027 08:30:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5294606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ce22/H5Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798792240; x=1830328240;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=hL226dxK6XIj+0DyW87JMpk3sW1pw8zg82KJynvnXsA=;
  b=ce22/H5Q1dcBV5X4NO0w9Sl6nkyzxmtoISJJZgK9Ln5xeWIhmyjyzs7c
   1jHEOm7imwNw9t7TczQMMvcstmM35NBY4UVHl5eDvuDqVYmt10O3TqyJG
   dmGD3PwiKpbuQdkN68BdllefTZOftULZSxpZ0bnxZwJ7OMxxVyaBd80i9
   hDkLf3L2HcMLEPbzOPmoLTSpronR4upaz/wmITpmmm0QMwRX0+HDhKNMf
   WNpnjgJwfFbrOgZpzTpKykICl1hyJ0S4IXCTdjWzrcRN9qAXARjWp6YJ9
   YfVdFMRXHI8Cu5HxAq4EtyrzOFb7dr3oZpmxueSFqR63G2IcON+77rkqA
   Q==;
X-CSE-ConnectionGUID: DEKUnrYcThObQTrZOIRcYg==
X-CSE-MsgGUID: Kxb4iozLRtG6ZKJBxDswfA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7660123"
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="7660123"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 00:30:39 -0800
X-CSE-ConnectionGUID: 8HqwCRxLQmOTMKjAmON1jA==
X-CSE-MsgGUID: lnDR3JcLQZu/KkdqZDtRqg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="12596803"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 01 Jan 2027 00:30:38 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjY1z-000000000rj-2Dr5;
	Fri, 01 Jan 2027 08:30:35 +0000
Date: Fri, 01 Jan 2027 09:30:04 +0100
From: kernel test robot <lkp@intel.com>
To: Frank Wunderlich <frank-w@public-files.de>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [frank-w-bpi-r2-4.14:pr/239]
 =?us-ascii?Q?drivers/misc/mediatek/connectivity/common/conn=5Fsoc/mt7623?=
 =?us-ascii?Q?/mtk=5Fwcn=5Fconsys=5Fhw.c:762:44:?= sparse: sparse: non-ANSI
 function declaration of function 'mtk_wcn_consys_get_pinctrl'
Message-ID: <20270101092118.fWgit0HI-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii

Hi Frank,

First bad commit (maybe != root cause):

tree:   https://github.com/frank-w/BPI-R2-4.14 pr/239
head:   c2d16d462690310ee8fe226b4470ece74b5eb8ea
commit: a97025e46e3896b8e94e4955cbfca35cef52d1b8 mt6625l: fixes for 7.4
date:   9 days ago
config: arm-randconfig-r2305-20270101 (https://download.01.org/0day-ci/archive/20270101/20270101092118.fWgit0HI-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 15.3.0
sparse: v0.6.5-rc1-508-g28d5bf99
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270101/20270101092118.fWgit0HI-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101092118.fWgit0HI-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/misc/mediatek/connectivity/common/conn_soc/mt7623/mtk_wcn_consys_hw.c:762:44: sparse: sparse: non-ANSI function declaration of function 'mtk_wcn_consys_get_pinctrl'
>> drivers/misc/mediatek/connectivity/common/conn_soc/mt7623/mtk_wcn_consys_hw.c:209:6: sparse: sparse: symbol 'mtk_wcn_consys_power_on' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/mt7623/mtk_wcn_consys_hw.c:225:6: sparse: sparse: symbol 'mtk_wcn_consys_power_off' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/mt7623/mtk_wcn_consys_hw.c:366:7: sparse: sparse: symbol 'mtk_wcn_consys_hw_gpio_ctrl' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/mt7623/mtk_wcn_consys_hw.c:570:7: sparse: sparse: symbol 'mtk_wcn_consys_hw_restore' was not declared. Should it be static?
>> drivers/misc/mediatek/connectivity/common/conn_soc/mt7623/mtk_wcn_consys_hw.c:746:24: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected unsigned char [usertype] *p_virtual_addr @@     got unsigned char [noderef] [usertype] __iomem * @@
   drivers/misc/mediatek/connectivity/common/conn_soc/mt7623/mtk_wcn_consys_hw.c:746:24: sparse:     expected unsigned char [usertype] *p_virtual_addr
   drivers/misc/mediatek/connectivity/common/conn_soc/mt7623/mtk_wcn_consys_hw.c:746:24: sparse:     got unsigned char [noderef] [usertype] __iomem *

vim +/mtk_wcn_consys_get_pinctrl +762 drivers/misc/mediatek/connectivity/common/conn_soc/mt7623/mtk_wcn_consys_hw.c

a18fcf2520d284 Frank Wunderlich 2026-12-12  569  
a18fcf2520d284 Frank Wunderlich 2026-12-12 @570  INT32 mtk_wcn_consys_hw_restore(struct device *device)
a18fcf2520d284 Frank Wunderlich 2026-12-12  571  {
a18fcf2520d284 Frank Wunderlich 2026-12-12  572  	UINT32 addrPhy = 0;
a18fcf2520d284 Frank Wunderlich 2026-12-12  573  
a18fcf2520d284 Frank Wunderlich 2026-12-12  574  	if (gConEmiPhyBase) {
a18fcf2520d284 Frank Wunderlich 2026-12-12  575  
a18fcf2520d284 Frank Wunderlich 2026-12-12  576  #if CONSYS_EMI_MPU_SETTING
a18fcf2520d284 Frank Wunderlich 2026-12-12  577  		/*set MPU for EMI share Memory */
a18fcf2520d284 Frank Wunderlich 2026-12-12  578  		WMT_PLAT_INFO_FUNC("setting MPU for EMI share memory\n");
a18fcf2520d284 Frank Wunderlich 2026-12-12  579  
a18fcf2520d284 Frank Wunderlich 2026-12-12  580  #if 0
a18fcf2520d284 Frank Wunderlich 2026-12-12  581  	emi_mpu_set_region_protection(gConEmiPhyBase + SZ_1M/2,
a18fcf2520d284 Frank Wunderlich 2026-12-12  582  		gConEmiPhyBase + SZ_1M,
a18fcf2520d284 Frank Wunderlich 2026-12-12  583  		5,
a18fcf2520d284 Frank Wunderlich 2026-12-12  584  		SET_ACCESS_PERMISSON(FORBIDDEN, NO_PROTECTION, FORBIDDEN, NO_PROTECTION));
a18fcf2520d284 Frank Wunderlich 2026-12-12  585  
a18fcf2520d284 Frank Wunderlich 2026-12-12  586  
a18fcf2520d284 Frank Wunderlich 2026-12-12  587  #else
a18fcf2520d284 Frank Wunderlich 2026-12-12  588  		WMT_PLAT_WARN_FUNC("not define platform config\n");
a18fcf2520d284 Frank Wunderlich 2026-12-12  589  #endif
a18fcf2520d284 Frank Wunderlich 2026-12-12  590  
a18fcf2520d284 Frank Wunderlich 2026-12-12  591  #endif
a18fcf2520d284 Frank Wunderlich 2026-12-12  592  		/*consys to ap emi remapping register:10001310, cal remapping address */
a18fcf2520d284 Frank Wunderlich 2026-12-12  593  		addrPhy = (gConEmiPhyBase & 0xFFF00000) >> 20;
a18fcf2520d284 Frank Wunderlich 2026-12-12  594  
a18fcf2520d284 Frank Wunderlich 2026-12-12  595  		/*enable consys to ap emi remapping bit12 */
a18fcf2520d284 Frank Wunderlich 2026-12-12  596  		addrPhy = addrPhy | 0x1000;
a18fcf2520d284 Frank Wunderlich 2026-12-12  597  
a18fcf2520d284 Frank Wunderlich 2026-12-12  598  		CONSYS_REG_WRITE(conn_reg.topckgen_base + CONSYS_EMI_MAPPING_OFFSET,
a18fcf2520d284 Frank Wunderlich 2026-12-12  599  				 CONSYS_REG_READ(conn_reg.topckgen_base + CONSYS_EMI_MAPPING_OFFSET) | addrPhy);
a18fcf2520d284 Frank Wunderlich 2026-12-12  600  
a18fcf2520d284 Frank Wunderlich 2026-12-12  601  		WMT_PLAT_INFO_FUNC("CONSYS_EMI_MAPPING dump in restore cb(0x%08x)\n",
a18fcf2520d284 Frank Wunderlich 2026-12-12  602  				   CONSYS_REG_READ(conn_reg.topckgen_base + CONSYS_EMI_MAPPING_OFFSET));
a18fcf2520d284 Frank Wunderlich 2026-12-12  603  
a18fcf2520d284 Frank Wunderlich 2026-12-12  604  #if 1
a18fcf2520d284 Frank Wunderlich 2026-12-12  605  		pEmibaseaddr = ioremap(gConEmiPhyBase + CONSYS_EMI_AP_PHY_OFFSET, CONSYS_EMI_MEM_SIZE);
a18fcf2520d284 Frank Wunderlich 2026-12-12  606  #else
a18fcf2520d284 Frank Wunderlich 2026-12-12  607  		pEmibaseaddr = ioremap(CONSYS_EMI_AP_PHY_BASE, CONSYS_EMI_MEM_SIZE);
a18fcf2520d284 Frank Wunderlich 2026-12-12  608  #endif
a18fcf2520d284 Frank Wunderlich 2026-12-12  609  		if (pEmibaseaddr) {
a18fcf2520d284 Frank Wunderlich 2026-12-12  610  			WMT_PLAT_INFO_FUNC("EMI mapping OK(0x%p)\n", pEmibaseaddr);
a18fcf2520d284 Frank Wunderlich 2026-12-12  611  			memset_io(pEmibaseaddr, 0, CONSYS_EMI_MEM_SIZE);
a18fcf2520d284 Frank Wunderlich 2026-12-12  612  		} else {
a18fcf2520d284 Frank Wunderlich 2026-12-12  613  			WMT_PLAT_ERR_FUNC("EMI mapping fail\n");
a18fcf2520d284 Frank Wunderlich 2026-12-12  614  		}
a18fcf2520d284 Frank Wunderlich 2026-12-12  615  	} else {
a18fcf2520d284 Frank Wunderlich 2026-12-12  616  		WMT_PLAT_ERR_FUNC("consys emi memory address gConEmiPhyBase invalid\n");
a18fcf2520d284 Frank Wunderlich 2026-12-12  617  	}
a18fcf2520d284 Frank Wunderlich 2026-12-12  618  
a18fcf2520d284 Frank Wunderlich 2026-12-12  619  	return 0;
a18fcf2520d284 Frank Wunderlich 2026-12-12  620  }
a18fcf2520d284 Frank Wunderlich 2026-12-12  621  
a18fcf2520d284 Frank Wunderlich 2026-12-12  622  /*Reserved memory by device tree!*/
a97025e46e3896 Frank Wunderlich 2026-12-14  623  #if LINUX_VERSION_CODE >= KERNEL_VERSION(7, 1, 0)
a97025e46e3896 Frank Wunderlich 2026-12-14  624  static int reserve_memory_consys_fn(unsigned long node, struct reserved_mem *rmem)
a97025e46e3896 Frank Wunderlich 2026-12-14  625  #else
a97025e46e3896 Frank Wunderlich 2026-12-14  626  static int reserve_memory_consys_fn(struct reserved_mem *rmem)
a97025e46e3896 Frank Wunderlich 2026-12-14  627  #endif
a18fcf2520d284 Frank Wunderlich 2026-12-12  628  {
a18fcf2520d284 Frank Wunderlich 2026-12-12  629  	WMT_PLAT_WARN_FUNC(" name: %s, base: 0x%llx, size: 0x%llx\n", rmem->name,
a18fcf2520d284 Frank Wunderlich 2026-12-12  630  			   (unsigned long long)rmem->base, (unsigned long long)rmem->size);
a18fcf2520d284 Frank Wunderlich 2026-12-12  631  	gConEmiPhyBase = rmem->base;
a18fcf2520d284 Frank Wunderlich 2026-12-12  632  	return 0;
a18fcf2520d284 Frank Wunderlich 2026-12-12  633  }
a18fcf2520d284 Frank Wunderlich 2026-12-12  634  
a97025e46e3896 Frank Wunderlich 2026-12-14  635  #if LINUX_VERSION_CODE >= KERNEL_VERSION(7, 1, 0)
a97025e46e3896 Frank Wunderlich 2026-12-14  636  static const struct reserved_mem_ops consys_reserved_mem_ops = {
a97025e46e3896 Frank Wunderlich 2026-12-14  637  	.node_init = reserve_memory_consys_fn,
a97025e46e3896 Frank Wunderlich 2026-12-14  638  };
a97025e46e3896 Frank Wunderlich 2026-12-14  639  
a97025e46e3896 Frank Wunderlich 2026-12-14  640  RESERVEDMEM_OF_DECLARE(reserve_memory_test, "mediatek,consys-reserve-memory", &consys_reserved_mem_ops);
a97025e46e3896 Frank Wunderlich 2026-12-14  641  #else
a18fcf2520d284 Frank Wunderlich 2026-12-12  642  RESERVEDMEM_OF_DECLARE(reserve_memory_test, "mediatek,consys-reserve-memory", reserve_memory_consys_fn);
a97025e46e3896 Frank Wunderlich 2026-12-14  643  #endif
a18fcf2520d284 Frank Wunderlich 2026-12-12  644  
a18fcf2520d284 Frank Wunderlich 2026-12-12  645  
a18fcf2520d284 Frank Wunderlich 2026-12-12  646  INT32 mtk_wcn_consys_hw_init(void)
a18fcf2520d284 Frank Wunderlich 2026-12-12  647  {
a18fcf2520d284 Frank Wunderlich 2026-12-12  648  
a18fcf2520d284 Frank Wunderlich 2026-12-12  649  	INT32 iRet = -1;
a18fcf2520d284 Frank Wunderlich 2026-12-12  650  	UINT32 addrPhy = 0;
a18fcf2520d284 Frank Wunderlich 2026-12-12  651  	INT32 i = 0;
a18fcf2520d284 Frank Wunderlich 2026-12-12  652  	struct device_node *node = NULL;
a18fcf2520d284 Frank Wunderlich 2026-12-12  653  
a18fcf2520d284 Frank Wunderlich 2026-12-12  654  	node = of_find_compatible_node(NULL, NULL, "mediatek,mt7623-consys");
a18fcf2520d284 Frank Wunderlich 2026-12-12  655  	if (node) {
a18fcf2520d284 Frank Wunderlich 2026-12-12  656  		/* registers base address */
a18fcf2520d284 Frank Wunderlich 2026-12-12  657  		conn_reg.mcu_base = (SIZE_T) of_iomap(node, i);
a18fcf2520d284 Frank Wunderlich 2026-12-12  658  		WMT_PLAT_DBG_FUNC("Get mcu register base(0x%zx)\n", conn_reg.mcu_base);
a18fcf2520d284 Frank Wunderlich 2026-12-12  659  		i++;
a18fcf2520d284 Frank Wunderlich 2026-12-12  660  
a18fcf2520d284 Frank Wunderlich 2026-12-12  661  		conn_reg.topckgen_base = (SIZE_T) of_iomap(node, i);
a18fcf2520d284 Frank Wunderlich 2026-12-12  662  		WMT_PLAT_DBG_FUNC("Get topckgen register base(0x%zx)\n", conn_reg.topckgen_base);
a18fcf2520d284 Frank Wunderlich 2026-12-12  663  		i++;
a18fcf2520d284 Frank Wunderlich 2026-12-12  664  	} else {
a18fcf2520d284 Frank Wunderlich 2026-12-12  665  		WMT_PLAT_ERR_FUNC("[%s] can't find CONSYS compatible node\n", __func__);
a18fcf2520d284 Frank Wunderlich 2026-12-12  666  		return iRet;
a18fcf2520d284 Frank Wunderlich 2026-12-12  667  	}
a18fcf2520d284 Frank Wunderlich 2026-12-12  668  	if (gConEmiPhyBase) {
a18fcf2520d284 Frank Wunderlich 2026-12-12  669  #if CONSYS_EMI_MPU_SETTING
a18fcf2520d284 Frank Wunderlich 2026-12-12  670  		/*set MPU for EMI share Memory */
a18fcf2520d284 Frank Wunderlich 2026-12-12  671  		WMT_PLAT_INFO_FUNC("setting MPU for EMI share memory\n");
a18fcf2520d284 Frank Wunderlich 2026-12-12  672  
a18fcf2520d284 Frank Wunderlich 2026-12-12  673  #if 0
a18fcf2520d284 Frank Wunderlich 2026-12-12  674  	emi_mpu_set_region_protection(gConEmiPhyBase + SZ_1M/2,
a18fcf2520d284 Frank Wunderlich 2026-12-12  675  		gConEmiPhyBase + SZ_1M,
a18fcf2520d284 Frank Wunderlich 2026-12-12  676  		5,
a18fcf2520d284 Frank Wunderlich 2026-12-12  677  		SET_ACCESS_PERMISSON(FORBIDDEN, NO_PROTECTION, FORBIDDEN, NO_PROTECTION));
a18fcf2520d284 Frank Wunderlich 2026-12-12  678  #else
a18fcf2520d284 Frank Wunderlich 2026-12-12  679  		WMT_PLAT_WARN_FUNC("not define platform config\n");
a18fcf2520d284 Frank Wunderlich 2026-12-12  680  #endif
a18fcf2520d284 Frank Wunderlich 2026-12-12  681  
a18fcf2520d284 Frank Wunderlich 2026-12-12  682  #endif
a18fcf2520d284 Frank Wunderlich 2026-12-12  683  		WMT_PLAT_DBG_FUNC("get consys start phy address(0x%zx)\n", (SIZE_T) gConEmiPhyBase);
a18fcf2520d284 Frank Wunderlich 2026-12-12  684  
a18fcf2520d284 Frank Wunderlich 2026-12-12  685  		/*consys to ap emi remapping register:10001310, cal remapping address */
a18fcf2520d284 Frank Wunderlich 2026-12-12  686  		addrPhy = (gConEmiPhyBase & 0xFFF00000) >> 20;
a18fcf2520d284 Frank Wunderlich 2026-12-12  687  
a18fcf2520d284 Frank Wunderlich 2026-12-12  688  		/*enable consys to ap emi remapping bit12 */
a18fcf2520d284 Frank Wunderlich 2026-12-12  689  		addrPhy = addrPhy | 0x1000;
a18fcf2520d284 Frank Wunderlich 2026-12-12  690  
a18fcf2520d284 Frank Wunderlich 2026-12-12  691  		CONSYS_REG_WRITE(conn_reg.topckgen_base + CONSYS_EMI_MAPPING_OFFSET,
a18fcf2520d284 Frank Wunderlich 2026-12-12  692  				 CONSYS_REG_READ(conn_reg.topckgen_base + CONSYS_EMI_MAPPING_OFFSET) | addrPhy);
a18fcf2520d284 Frank Wunderlich 2026-12-12  693  
a18fcf2520d284 Frank Wunderlich 2026-12-12  694  		WMT_PLAT_INFO_FUNC("CONSYS_EMI_MAPPING dump(0x%08x)\n",
a18fcf2520d284 Frank Wunderlich 2026-12-12  695  				   CONSYS_REG_READ(conn_reg.topckgen_base + CONSYS_EMI_MAPPING_OFFSET));
a18fcf2520d284 Frank Wunderlich 2026-12-12  696  
a18fcf2520d284 Frank Wunderlich 2026-12-12  697  #if 1
a18fcf2520d284 Frank Wunderlich 2026-12-12  698  		pEmibaseaddr = ioremap(gConEmiPhyBase + CONSYS_EMI_AP_PHY_OFFSET, CONSYS_EMI_MEM_SIZE);
a18fcf2520d284 Frank Wunderlich 2026-12-12  699  #else
a18fcf2520d284 Frank Wunderlich 2026-12-12  700  		pEmibaseaddr = ioremap(CONSYS_EMI_AP_PHY_BASE, CONSYS_EMI_MEM_SIZE);
a18fcf2520d284 Frank Wunderlich 2026-12-12  701  #endif
a18fcf2520d284 Frank Wunderlich 2026-12-12  702  		/* pEmibaseaddr = ioremap_nocache(0x80090400,270*KBYTE); */
a18fcf2520d284 Frank Wunderlich 2026-12-12  703  		if (pEmibaseaddr) {
a18fcf2520d284 Frank Wunderlich 2026-12-12  704  			WMT_PLAT_INFO_FUNC("EMI mapping OK(0x%p)\n", pEmibaseaddr);
a18fcf2520d284 Frank Wunderlich 2026-12-12  705  			memset_io(pEmibaseaddr, 0, CONSYS_EMI_MEM_SIZE);
a18fcf2520d284 Frank Wunderlich 2026-12-12  706  			iRet = 0;
a18fcf2520d284 Frank Wunderlich 2026-12-12  707  		} else {
a18fcf2520d284 Frank Wunderlich 2026-12-12  708  			WMT_PLAT_ERR_FUNC("EMI mapping fail\n");
a18fcf2520d284 Frank Wunderlich 2026-12-12  709  		}
a18fcf2520d284 Frank Wunderlich 2026-12-12  710  	} else {
a18fcf2520d284 Frank Wunderlich 2026-12-12  711  		WMT_PLAT_ERR_FUNC("consys emi memory address gConEmiPhyBase invalid\n");
a18fcf2520d284 Frank Wunderlich 2026-12-12  712  	}
a18fcf2520d284 Frank Wunderlich 2026-12-12  713  #ifdef CONFIG_MTK_HIBERNATION
a18fcf2520d284 Frank Wunderlich 2026-12-12  714  	WMT_PLAT_INFO_FUNC("register connsys restore cb for complying with IPOH function\n");
a18fcf2520d284 Frank Wunderlich 2026-12-12  715  	register_swsusp_restore_noirq_func(ID_M_CONNSYS, mtk_wcn_consys_hw_restore, NULL);
a18fcf2520d284 Frank Wunderlich 2026-12-12  716  #endif
a18fcf2520d284 Frank Wunderlich 2026-12-12  717  	iRet = platform_driver_register(&mtk_wmt_dev_drv);
a18fcf2520d284 Frank Wunderlich 2026-12-12  718  	if (iRet)
a18fcf2520d284 Frank Wunderlich 2026-12-12  719  		WMT_PLAT_ERR_FUNC("WMT platform driver registered failed(%d)\n", iRet);
a18fcf2520d284 Frank Wunderlich 2026-12-12  720  	return iRet;
a18fcf2520d284 Frank Wunderlich 2026-12-12  721  }
a18fcf2520d284 Frank Wunderlich 2026-12-12  722  
a18fcf2520d284 Frank Wunderlich 2026-12-12  723  INT32 mtk_wcn_consys_hw_deinit(void)
a18fcf2520d284 Frank Wunderlich 2026-12-12  724  {
a18fcf2520d284 Frank Wunderlich 2026-12-12  725  	if (pEmibaseaddr) {
a18fcf2520d284 Frank Wunderlich 2026-12-12  726  		iounmap(pEmibaseaddr);
a18fcf2520d284 Frank Wunderlich 2026-12-12  727  		pEmibaseaddr = NULL;
a18fcf2520d284 Frank Wunderlich 2026-12-12  728  	}
a18fcf2520d284 Frank Wunderlich 2026-12-12  729  #ifdef CONFIG_MTK_HIBERNATION
a18fcf2520d284 Frank Wunderlich 2026-12-12  730  	unregister_swsusp_restore_noirq_func(ID_M_CONNSYS);
a18fcf2520d284 Frank Wunderlich 2026-12-12  731  #endif
a18fcf2520d284 Frank Wunderlich 2026-12-12  732  
a18fcf2520d284 Frank Wunderlich 2026-12-12  733  	platform_driver_unregister(&mtk_wmt_dev_drv);
a18fcf2520d284 Frank Wunderlich 2026-12-12  734  	return 0;
a18fcf2520d284 Frank Wunderlich 2026-12-12  735  }
a18fcf2520d284 Frank Wunderlich 2026-12-12  736  
a18fcf2520d284 Frank Wunderlich 2026-12-12  737  UINT8 *mtk_wcn_consys_emi_virt_addr_get(UINT32 ctrl_state_offset)
a18fcf2520d284 Frank Wunderlich 2026-12-12  738  {
a18fcf2520d284 Frank Wunderlich 2026-12-12  739  	UINT8 *p_virtual_addr = NULL;
a18fcf2520d284 Frank Wunderlich 2026-12-12  740  
a18fcf2520d284 Frank Wunderlich 2026-12-12  741  	if (!pEmibaseaddr) {
a18fcf2520d284 Frank Wunderlich 2026-12-12  742  		WMT_PLAT_ERR_FUNC("EMI base address is NULL\n");
a18fcf2520d284 Frank Wunderlich 2026-12-12  743  		return NULL;
a18fcf2520d284 Frank Wunderlich 2026-12-12  744  	}
a18fcf2520d284 Frank Wunderlich 2026-12-12  745  	WMT_PLAT_DBG_FUNC("ctrl_state_offset(%08x)\n", ctrl_state_offset);
a18fcf2520d284 Frank Wunderlich 2026-12-12 @746  	p_virtual_addr = pEmibaseaddr + ctrl_state_offset;
a18fcf2520d284 Frank Wunderlich 2026-12-12  747  
a18fcf2520d284 Frank Wunderlich 2026-12-12  748  	return p_virtual_addr;
a18fcf2520d284 Frank Wunderlich 2026-12-12  749  }
a18fcf2520d284 Frank Wunderlich 2026-12-12  750  
a18fcf2520d284 Frank Wunderlich 2026-12-12  751  UINT32 mtk_wcn_consys_soc_chipid(void)
a18fcf2520d284 Frank Wunderlich 2026-12-12  752  {
a18fcf2520d284 Frank Wunderlich 2026-12-12  753  	return PLATFORM_SOC_CHIP;
a18fcf2520d284 Frank Wunderlich 2026-12-12  754  }
a18fcf2520d284 Frank Wunderlich 2026-12-12  755  
a18fcf2520d284 Frank Wunderlich 2026-12-12  756  struct device *wmt_plat_get_device(VOID)
a18fcf2520d284 Frank Wunderlich 2026-12-12  757  {
a18fcf2520d284 Frank Wunderlich 2026-12-12  758  	return my_pdev ? &my_pdev->dev : NULL;
a18fcf2520d284 Frank Wunderlich 2026-12-12  759  }
a18fcf2520d284 Frank Wunderlich 2026-12-12  760  EXPORT_SYMBOL(wmt_plat_get_device);
a18fcf2520d284 Frank Wunderlich 2026-12-12  761  
a18fcf2520d284 Frank Wunderlich 2026-12-12 @762  struct pinctrl *mtk_wcn_consys_get_pinctrl()

:::::: The code at line 762 was first introduced by commit
:::::: a18fcf2520d284e29a2b87dbe07af3a06c474f91 mt6625l: add ported consys driver

:::::: TO: Frank Wunderlich <frank-w@public-files.de>
:::::: CC: Frank Wunderlich <frank-w@public-files.de>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
