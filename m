Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873000;
	b=fjUFjgjyiv7+xNTnBhHTP+T4rJCbH4AicigL3HWHInPjt0Kzb66R1ip8gANeWR8eQ9Ir
	 06i4fVNIFQF7IZn1ZZORPTl1xlsWS/i52NV1d9ZcIRrR+BGxevZn/mLpY0Tl/6eyCrebG
	 GQdsevtizd5NoIbFp/CgjwphG4cyUXMueJRH5dvL+PLKVfsB74SXcghDzy+T2q6Lcym8G
	 ukH6/ks4j8PvW5uu7X3e95gLxZqlrBRb294px648Sc+wMnhRoxwI7yPXf3JTFwcYa+D1I
	 PZnmEalAYCWTW2gf95MrrGj8pmtD+1x+M5Ki1r0X7JEbM4uDOKlhEITak8XWJ5/2cSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873000;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=hplirURxV//mbR+kyfxVAr9vLMn0gsDfgBAc0GDElRY=;
	b=oO/5da4WdNLACr/4jdt1VOg2FP6DRcE0npIg5XGapJ9vKCsc/hUtCMkRArO5rRrt6Ct3
	 dxP5WhWfKTvu/WwexlNHPHZvTpNVPoSXqQqZ7I+bweIeIbOKqtxB+T4e0o2KU+Vtn47Jd
	 5YfCI8apHT9zr62WyexeqcokvB1eAaNLnKiIGMBQZirOxEpMmHtKOwbRA7MU51MnG6Tg6
	 nYYLmB2Q5vJ4sgrp503iK22eErmEmALOV3CK8xe87LNbsqXn/ZplX7+Emu610BIgGRgQM
	 iz51THTwcS+NJj4ioqRIlN3NytHcs8sH7dCkl/a/M5cZNioKoTfydRWQ80i7U4j6ZkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bOua+cLj;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E105606A31A
	for <oe-kbuild-all@lists.linux.dev>; Thu, 10 Dec 2026 03:23:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E105606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bOua+cLj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796873000; x=1828409000;
  h=date:from:to:cc:subject:message-id;
  bh=hplirURxV//mbR+kyfxVAr9vLMn0gsDfgBAc0GDElRY=;
  b=bOua+cLjj3EeRMhkSUAEizgEAbsYhUQfGwuxS/P/Wet5DBXDwVN7iS+t
   TMcj6R9k9LqIvw9p2FiOvPX/6EdRfL2UFsQp9nXwmwdujhlRQSJC6OyvN
   uT1ccVu1kxt8EV+EpouopeKe4vjhEQRMh/P7GiCHWX+77L9UJ5gkfc6oi
   HBQNe1MDZddVq7BM4yyC3vCDOuqDGdAayN5oAV+yteKQcns1EuUfZqEDJ
   i6bSSPd2N8bn2oAP9TSNDCeNlDXomSrQipiBoJYo9abUyKPtBIfHNWeTh
   /3SrtbEygQkoyZtlr8ljpPEXpApvdITQ3XpWXh5uADYWJ0o6+9qAjHfLQ
   w==;
X-CSE-ConnectionGUID: pA+52mr3Sgm/JFsoQijN4A==
X-CSE-MsgGUID: 5DEc24MjSwCqfMzI6PDbrA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5879894"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5879894"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 19:23:19 -0800
X-CSE-ConnectionGUID: 5y4u972STMuh/W+NfCROew==
X-CSE-MsgGUID: r/elGlaHRo20zpcpabmUWQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15430140"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 09 Dec 2026 19:23:17 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbUkV-000000001R9-0bh4;
	Thu, 10 Dec 2026 03:23:15 +0000
Date: Thu, 10 Dec 2026 04:23:09 +0100
From: kernel test robot <lkp@intel.com>
To: Srirangan Madhavan <smadhavan@nvidia.com>
Cc: oe-kbuild-all@lists.linux.dev, Dave Jiang <dave.jiang@intel.com>
Subject: [djiang:cxl-reset-v18-repro 15/24] drivers/pci/cxl.c:71:31:
 sparse: sparse: incorrect type in return expression (different address
 spaces)
Message-ID: <20261210042142.QldkXg49-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/djiang/linux.git cxl-reset-v18-repro
head:   3f0be7f1cbe2eaada072eaa41ebb8ba1afec2005
commit: 30a6bed8e1f1646e408e54c7254fdc0d23a3acec [15/24] PCI/CXL: Cache endpoint HDM state during PCI enumeration
config: parisc-randconfig-r2311-20261210 (https://download.01.org/0day-ci/archive/20261210/20261210042142.QldkXg49-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 8.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261210/20261210042142.QldkXg49-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261210042142.QldkXg49-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/pci/cxl.c:71:31: sparse: sparse: incorrect type in return expression (different address spaces) @@     expected void [noderef] __iomem * @@     got void * @@
   drivers/pci/cxl.c:71:31: sparse:     expected void [noderef] __iomem *
   drivers/pci/cxl.c:71:31: sparse:     got void *
   drivers/pci/cxl.c:73:31: sparse: sparse: incorrect type in return expression (different address spaces) @@     expected void [noderef] __iomem * @@     got void * @@
   drivers/pci/cxl.c:73:31: sparse:     expected void [noderef] __iomem *
   drivers/pci/cxl.c:73:31: sparse:     got void *
   drivers/pci/cxl.c:76:31: sparse: sparse: incorrect type in return expression (different address spaces) @@     expected void [noderef] __iomem * @@     got void * @@
   drivers/pci/cxl.c:76:31: sparse:     expected void [noderef] __iomem *
   drivers/pci/cxl.c:76:31: sparse:     got void *
   drivers/pci/cxl.c:79:31: sparse: sparse: incorrect type in return expression (different address spaces) @@     expected void [noderef] __iomem * @@     got void * @@
   drivers/pci/cxl.c:79:31: sparse:     expected void [noderef] __iomem *
   drivers/pci/cxl.c:79:31: sparse:     got void *
   drivers/pci/cxl.c:83:31: sparse: sparse: incorrect type in return expression (different address spaces) @@     expected void [noderef] __iomem * @@     got void * @@
   drivers/pci/cxl.c:83:31: sparse:     expected void [noderef] __iomem *
   drivers/pci/cxl.c:83:31: sparse:     got void *
   drivers/pci/cxl.c:89:31: sparse: sparse: incorrect type in return expression (different address spaces) @@     expected void [noderef] __iomem * @@     got void * @@
   drivers/pci/cxl.c:89:31: sparse:     expected void [noderef] __iomem *
   drivers/pci/cxl.c:89:31: sparse:     got void *

vim +71 drivers/pci/cxl.c

    58	
    59	static void __iomem *cxl_pci_hdm_map_regs(struct pci_dev *pdev,
    60						  struct cxl_register_map *map,
    61						  resource_size_t *hdm_offset,
    62						  int *decoder_count)
    63	{
    64		struct cxl_reg_map *hdm_map = &map->component_map.hdm_decoder;
    65		void __iomem *hdm;
    66		int rc;
    67	
    68		/* cxl_setup_regs() populates hdm_map, including its valid bit. */
    69		rc = cxl_setup_regs(map);
    70		if (rc)
  > 71			return ERR_PTR(rc);
    72		if (!hdm_map->valid)
    73			return ERR_PTR(-ENODEV);
    74		if (hdm_map->offset > map->max_size ||
    75		    hdm_map->size > map->max_size - hdm_map->offset)
    76			return ERR_PTR(-ENXIO);
    77		if (check_add_overflow(map->bar_offset,
    78				       (resource_size_t)hdm_map->offset, hdm_offset))
    79			return ERR_PTR(-EOVERFLOW);
    80	
    81		hdm = ioremap(map->resource + hdm_map->offset, hdm_map->size);
    82		if (!hdm)
    83			return ERR_PTR(-ENOMEM);
    84	
    85		*decoder_count = cxl_hdm_decoder_count_mapped(&pdev->dev, hdm,
    86							      hdm_map->size);
    87		if (*decoder_count < 0) {
    88			iounmap(hdm);
    89			return ERR_PTR(*decoder_count);
    90		}
    91	
    92		return hdm;
    93	}
    94	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
