Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605105;
	b=wlpCi0RPL/iu2DFzbpc7bf0KO1NfwmEF0RFrSJbM3MAlBN59+KUGGVzA6Yp6wkhoybbO
	 dwdXoai/PdOEp0Au/FH2O0h7k7hmnj3MzR93s8hS/RF27TbALToH+UNpT/TASXvdIZahS
	 s0wBNB1RQ/HUy6lwFcdkiDw4pRnyMzBCipSRIBEV5/6vk2ncwIf3taWPjL9aVxumWkTe7
	 8/XQXvDelxridNKinVZlNGwMKb/Tu9NbzdYU9ZdYLXUd5kZOEcA2RUIItO/6y6AQK9hBV
	 n2iiiFLGwkJC5Bt1FOX4A6CviYlmQmhazPFz9zIDFm7jEuX4W9rqMSJ7DKBdXL8fOOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605105;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=n/zCn/Mvm1KznJFAeMb40JU+EMi7ehUptFlZo0NE+Oo=;
	b=yud+9nUovKYGKBkDb5XTV41GqALcDbuk5NqXnwEChyoXFifyUqJ9LocdYLPmwiqNG6RP
	 6Td4EYLmxPmhyHnBwaJK012qTcmBxTvfo5zMOgqFmxxNBeUkuNJp1adGalXp7ZpEQqjNi
	 AdIwKmDFdM2mbqcKps+9ecCqW9pvTm8RRIFBkJ0frwtuThVUwjUs2mDxl/FHAVm6zyjbh
	 O1GmV0Rj8oSbf/VqC2jiksG4tjkwZ8Ov+g1l14EWl8ZWzVMnS8GrgMX3t0y+kcHe+mjF2
	 B1Qczg3M/04bJG5tQIq1/EDw96GjQQVosXDe9eTxNI99y/Rq/9s9ngLpFNY2E5WVuLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NLLbxYRr;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FAC0606A32E
	for <oe-kbuild-all@lists.linux.dev>; Fri, 18 Dec 2026 14:45:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FAC0606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NLLbxYRr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797605105; x=1829141105;
  h=date:from:to:cc:subject:message-id;
  bh=n/zCn/Mvm1KznJFAeMb40JU+EMi7ehUptFlZo0NE+Oo=;
  b=NLLbxYRrQNqBtZ5TvdCetLmV/W//19i8rvNQAY9uyNjrKGINITPiO+rc
   7c2V9fFSDkWAeGHsjLeHRi2gj/TvpdmFL+EnmjEXXd2TThbYm7m0f49nV
   /O0Ry3VW4XbTRQCCd5LwLVeyygKgu5XFnY8k8W4YPqw0mZ6m0gxOG0q7W
   iud6XRfGuXprGhPROkdQaLRM00Jr3w0mM3tyIBQzJR5PBmMgIPi4xP62C
   1+JJS8O76wyQsMYkGo34ItQUfC/dN1gLb3HLX6ljP9uFz2ijjw9sCdJBj
   tP+w2PIVnkphhQy2WPgSq2LwtIfMDm9mjEBoFyFwwlh4FZbK4o4/Cf1ua
   g==;
X-CSE-ConnectionGUID: Jg7HkLD+Qre8MNqug5tTdw==
X-CSE-MsgGUID: LRpDHyy0QTCJTP0EzyryDw==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6644993"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6644993"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 06:45:04 -0800
X-CSE-ConnectionGUID: jo3/OFJvTHKh0tfBhfp34Q==
X-CSE-MsgGUID: TfuqnREwSoyKtXZVgTl6lA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17943717"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 18 Dec 2026 06:45:02 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeZCd-000000004dL-26pG;
	Fri, 18 Dec 2026 14:44:59 +0000
Date: Fri, 18 Dec 2026 15:43:59 +0100
From: kernel test robot <lkp@intel.com>
To: Rosen Penev <rosenp@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@nxp.com>
Subject: drivers/dma/fsl_raid.c:116:17: sparse: sparse: incorrect
 type in argument 1 (different base types)
Message-ID: <20261218154007.85K5ANBe-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   93204efc930bd7e1d6c4ac323e77b7d1bd856023
commit: 68b7fbc235290937e4e2daa097896b6b94618f15 dma: fsl_raid: keep MMIO bases as void __iomem and cast at access
date:   5 months ago
config: powerpc-randconfig-r2301-20261218 (https://download.01.org/0day-ci/archive/20261218/20261218154007.85K5ANBe-lkp@intel.com/config)
compiler: powerpc-linux-gcc (GCC) 8.5.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218154007.85K5ANBe-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 68b7fbc23529 ("dma: fsl_raid: keep MMIO bases as void __iomem and cast at access")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261218154007.85K5ANBe-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/dma/fsl_raid.c:116:17: sparse: sparse: incorrect type in argument 1 (different base types) @@     expected unsigned int const volatile [noderef] [usertype] __iomem *addr @@     got restricted __be32 [noderef] __iomem * @@
   drivers/dma/fsl_raid.c:116:17: sparse:     expected unsigned int const volatile [noderef] [usertype] __iomem *addr
   drivers/dma/fsl_raid.c:116:17: sparse:     got restricted __be32 [noderef] __iomem *
>> drivers/dma/fsl_raid.c:130:34: sparse: sparse: incorrect type in argument 1 (different base types) @@     expected unsigned int volatile [noderef] [usertype] __iomem *addr @@     got restricted __be32 [noderef] __iomem * @@
   drivers/dma/fsl_raid.c:130:34: sparse:     expected unsigned int volatile [noderef] [usertype] __iomem *addr
   drivers/dma/fsl_raid.c:130:34: sparse:     got restricted __be32 [noderef] __iomem *
   drivers/dma/fsl_raid.c:170:17: sparse: sparse: incorrect type in argument 1 (different base types) @@     expected unsigned int const volatile [noderef] [usertype] __iomem *addr @@     got restricted __be32 [noderef] __iomem * @@
   drivers/dma/fsl_raid.c:170:17: sparse:     expected unsigned int const volatile [noderef] [usertype] __iomem *addr
   drivers/dma/fsl_raid.c:170:17: sparse:     got restricted __be32 [noderef] __iomem *
   drivers/dma/fsl_raid.c:195:34: sparse: sparse: incorrect type in argument 1 (different base types) @@     expected unsigned int volatile [noderef] [usertype] __iomem *addr @@     got restricted __be32 [noderef] __iomem * @@
   drivers/dma/fsl_raid.c:195:34: sparse:     expected unsigned int volatile [noderef] [usertype] __iomem *addr
   drivers/dma/fsl_raid.c:195:34: sparse:     got restricted __be32 [noderef] __iomem *
   drivers/dma/fsl_raid.c:209:36: sparse: sparse: incorrect type in argument 1 (different base types) @@     expected unsigned int const volatile [noderef] [usertype] __iomem *addr @@     got restricted __be32 [noderef] __iomem * @@
   drivers/dma/fsl_raid.c:209:36: sparse:     expected unsigned int const volatile [noderef] [usertype] __iomem *addr
   drivers/dma/fsl_raid.c:209:36: sparse:     got restricted __be32 [noderef] __iomem *
   drivers/dma/fsl_raid.c:219:42: sparse: sparse: incorrect type in argument 1 (different base types) @@     expected unsigned int const volatile [noderef] [usertype] __iomem *addr @@     got restricted __be32 [noderef] __iomem * @@
   drivers/dma/fsl_raid.c:219:42: sparse:     expected unsigned int const volatile [noderef] [usertype] __iomem *addr
   drivers/dma/fsl_raid.c:219:42: sparse:     got restricted __be32 [noderef] __iomem *
   drivers/dma/fsl_raid.c:225:26: sparse: sparse: incorrect type in argument 1 (different base types) @@     expected unsigned int volatile [noderef] [usertype] __iomem *addr @@     got restricted __be32 [noderef] __iomem * @@
   drivers/dma/fsl_raid.c:225:26: sparse:     expected unsigned int volatile [noderef] [usertype] __iomem *addr
   drivers/dma/fsl_raid.c:225:26: sparse:     got restricted __be32 [noderef] __iomem *
   drivers/dma/fsl_raid.c:338:18: sparse: sparse: incompatible types for operation (<=):
   drivers/dma/fsl_raid.c:338:18: sparse:    struct fsl_re_desc *[assigned] desc
   drivers/dma/fsl_raid.c:338:18: sparse:    int
   drivers/dma/fsl_raid.c:462:18: sparse: sparse: incompatible types for operation (<=):
   drivers/dma/fsl_raid.c:462:18: sparse:    struct fsl_re_desc *[assigned] desc
   drivers/dma/fsl_raid.c:462:18: sparse:    int
   drivers/dma/fsl_raid.c:546:18: sparse: sparse: incompatible types for operation (<=):
   drivers/dma/fsl_raid.c:546:18: sparse:    struct fsl_re_desc *[assigned] desc
   drivers/dma/fsl_raid.c:546:18: sparse:    int
   drivers/dma/fsl_raid.c:711:23: sparse: sparse: incorrect type in argument 1 (different base types) @@     expected unsigned int volatile [noderef] [usertype] __iomem *addr @@     got restricted __be32 [noderef] __iomem * @@
   drivers/dma/fsl_raid.c:711:23: sparse:     expected unsigned int volatile [noderef] [usertype] __iomem *addr
   drivers/dma/fsl_raid.c:711:23: sparse:     got restricted __be32 [noderef] __iomem *
   drivers/dma/fsl_raid.c:713:23: sparse: sparse: incorrect type in argument 1 (different base types) @@     expected unsigned int volatile [noderef] [usertype] __iomem *addr @@     got restricted __be32 [noderef] __iomem * @@
   drivers/dma/fsl_raid.c:713:23: sparse:     expected unsigned int volatile [noderef] [usertype] __iomem *addr
   drivers/dma/fsl_raid.c:713:23: sparse:     got restricted __be32 [noderef] __iomem *
   drivers/dma/fsl_raid.c:715:23: sparse: sparse: incorrect type in argument 1 (different base types) @@     expected unsigned int volatile [noderef] [usertype] __iomem *addr @@     got restricted __be32 [noderef] __iomem * @@
   drivers/dma/fsl_raid.c:715:23: sparse:     expected unsigned int volatile [noderef] [usertype] __iomem *addr
   drivers/dma/fsl_raid.c:715:23: sparse:     got restricted __be32 [noderef] __iomem *
   drivers/dma/fsl_raid.c:717:23: sparse: sparse: incorrect type in argument 1 (different base types) @@     expected unsigned int volatile [noderef] [usertype] __iomem *addr @@     got restricted __be32 [noderef] __iomem * @@
   drivers/dma/fsl_raid.c:717:23: sparse:     expected unsigned int volatile [noderef] [usertype] __iomem *addr
   drivers/dma/fsl_raid.c:717:23: sparse:     got restricted __be32 [noderef] __iomem *
   drivers/dma/fsl_raid.c:719:23: sparse: sparse: incorrect type in argument 1 (different base types) @@     expected unsigned int volatile [noderef] [usertype] __iomem *addr @@     got restricted __be32 [noderef] __iomem * @@
   drivers/dma/fsl_raid.c:719:23: sparse:     expected unsigned int volatile [noderef] [usertype] __iomem *addr
   drivers/dma/fsl_raid.c:719:23: sparse:     got restricted __be32 [noderef] __iomem *
   drivers/dma/fsl_raid.c:721:23: sparse: sparse: incorrect type in argument 1 (different base types) @@     expected unsigned int volatile [noderef] [usertype] __iomem *addr @@     got restricted __be32 [noderef] __iomem * @@
   drivers/dma/fsl_raid.c:721:23: sparse:     expected unsigned int volatile [noderef] [usertype] __iomem *addr
   drivers/dma/fsl_raid.c:721:23: sparse:     got restricted __be32 [noderef] __iomem *
   drivers/dma/fsl_raid.c:725:31: sparse: sparse: incorrect type in argument 1 (different base types) @@     expected unsigned int const volatile [noderef] [usertype] __iomem *addr @@     got restricted __be32 [noderef] __iomem * @@
   drivers/dma/fsl_raid.c:725:31: sparse:     expected unsigned int const volatile [noderef] [usertype] __iomem *addr
   drivers/dma/fsl_raid.c:725:31: sparse:     got restricted __be32 [noderef] __iomem *
   drivers/dma/fsl_raid.c:728:23: sparse: sparse: incorrect type in argument 1 (different base types) @@     expected unsigned int volatile [noderef] [usertype] __iomem *addr @@     got restricted __be32 [noderef] __iomem * @@
   drivers/dma/fsl_raid.c:728:23: sparse:     expected unsigned int volatile [noderef] [usertype] __iomem *addr
   drivers/dma/fsl_raid.c:728:23: sparse:     got restricted __be32 [noderef] __iomem *
   drivers/dma/fsl_raid.c:734:23: sparse: sparse: incorrect type in argument 1 (different base types) @@     expected unsigned int volatile [noderef] [usertype] __iomem *addr @@     got restricted __be32 [noderef] __iomem * @@
   drivers/dma/fsl_raid.c:734:23: sparse:     expected unsigned int volatile [noderef] [usertype] __iomem *addr
   drivers/dma/fsl_raid.c:734:23: sparse:     got restricted __be32 [noderef] __iomem *
   drivers/dma/fsl_raid.c:773:19: sparse: sparse: incorrect type in argument 1 (different base types) @@     expected unsigned int volatile [noderef] [usertype] __iomem *addr @@     got restricted __be32 [noderef] __iomem * @@
   drivers/dma/fsl_raid.c:773:19: sparse:     expected unsigned int volatile [noderef] [usertype] __iomem *addr
   drivers/dma/fsl_raid.c:773:19: sparse:     got restricted __be32 [noderef] __iomem *
   drivers/dma/fsl_raid.c:776:19: sparse: sparse: incorrect type in argument 1 (different base types) @@     expected unsigned int volatile [noderef] [usertype] __iomem *addr @@     got restricted __be32 [noderef] __iomem * @@
   drivers/dma/fsl_raid.c:776:19: sparse:     expected unsigned int volatile [noderef] [usertype] __iomem *addr
   drivers/dma/fsl_raid.c:776:19: sparse:     got restricted __be32 [noderef] __iomem *
   drivers/dma/fsl_raid.c:778:9: sparse: sparse: incorrect type in argument 1 (different base types) @@     expected unsigned int const volatile [noderef] [usertype] __iomem *addr @@     got restricted __be32 [noderef] __iomem * @@
   drivers/dma/fsl_raid.c:778:9: sparse:     expected unsigned int const volatile [noderef] [usertype] __iomem *addr
   drivers/dma/fsl_raid.c:778:9: sparse:     got restricted __be32 [noderef] __iomem *
   drivers/dma/fsl_raid.c:778:9: sparse: sparse: incorrect type in argument 1 (different base types) @@     expected unsigned int const volatile [noderef] [usertype] __iomem *addr @@     got restricted __be32 [noderef] __iomem * @@
   drivers/dma/fsl_raid.c:778:9: sparse:     expected unsigned int const volatile [noderef] [usertype] __iomem *addr
   drivers/dma/fsl_raid.c:778:9: sparse:     got restricted __be32 [noderef] __iomem *
   drivers/dma/fsl_raid.c:778:9: sparse: sparse: incorrect type in argument 1 (different base types) @@     expected unsigned int const volatile [noderef] [usertype] __iomem *addr @@     got restricted __be32 [noderef] __iomem * @@
   drivers/dma/fsl_raid.c:778:9: sparse:     expected unsigned int const volatile [noderef] [usertype] __iomem *addr
   drivers/dma/fsl_raid.c:778:9: sparse:     got restricted __be32 [noderef] __iomem *

vim +116 drivers/dma/fsl_raid.c

ad80da658bbcaaa Xuelin Shi 2015-03-03  104  
ad80da658bbcaaa Xuelin Shi 2015-03-03  105  /* Copy descriptor from per chan software queue into hardware job ring */
ad80da658bbcaaa Xuelin Shi 2015-03-03  106  static void fsl_re_issue_pending(struct dma_chan *chan)
ad80da658bbcaaa Xuelin Shi 2015-03-03  107  {
ad80da658bbcaaa Xuelin Shi 2015-03-03  108  	struct fsl_re_chan *re_chan;
ad80da658bbcaaa Xuelin Shi 2015-03-03  109  	int avail;
ad80da658bbcaaa Xuelin Shi 2015-03-03  110  	struct fsl_re_desc *desc, *_desc;
ad80da658bbcaaa Xuelin Shi 2015-03-03  111  	unsigned long flags;
ad80da658bbcaaa Xuelin Shi 2015-03-03  112  
ad80da658bbcaaa Xuelin Shi 2015-03-03  113  	re_chan = container_of(chan, struct fsl_re_chan, chan);
ad80da658bbcaaa Xuelin Shi 2015-03-03  114  
ad80da658bbcaaa Xuelin Shi 2015-03-03  115  	spin_lock_irqsave(&re_chan->desc_lock, flags);
ad80da658bbcaaa Xuelin Shi 2015-03-03 @116  	avail = FSL_RE_SLOT_AVAIL(
ad80da658bbcaaa Xuelin Shi 2015-03-03  117  		in_be32(&re_chan->jrregs->inbring_slot_avail));
ad80da658bbcaaa Xuelin Shi 2015-03-03  118  
ad80da658bbcaaa Xuelin Shi 2015-03-03  119  	list_for_each_entry_safe(desc, _desc, &re_chan->submit_q, node) {
ad80da658bbcaaa Xuelin Shi 2015-03-03  120  		if (!avail)
ad80da658bbcaaa Xuelin Shi 2015-03-03  121  			break;
ad80da658bbcaaa Xuelin Shi 2015-03-03  122  
ad80da658bbcaaa Xuelin Shi 2015-03-03  123  		list_move_tail(&desc->node, &re_chan->active_q);
ad80da658bbcaaa Xuelin Shi 2015-03-03  124  
ad80da658bbcaaa Xuelin Shi 2015-03-03  125  		memcpy(&re_chan->inb_ring_virt_addr[re_chan->inb_count],
ad80da658bbcaaa Xuelin Shi 2015-03-03  126  		       &desc->hwdesc, sizeof(struct fsl_re_hw_desc));
ad80da658bbcaaa Xuelin Shi 2015-03-03  127  
ad80da658bbcaaa Xuelin Shi 2015-03-03  128  		re_chan->inb_count = (re_chan->inb_count + 1) &
ad80da658bbcaaa Xuelin Shi 2015-03-03  129  						FSL_RE_RING_SIZE_MASK;
ad80da658bbcaaa Xuelin Shi 2015-03-03 @130  		out_be32(&re_chan->jrregs->inbring_add_job, FSL_RE_ADD_JOB(1));
ad80da658bbcaaa Xuelin Shi 2015-03-03  131  		avail--;
ad80da658bbcaaa Xuelin Shi 2015-03-03  132  	}
ad80da658bbcaaa Xuelin Shi 2015-03-03  133  	spin_unlock_irqrestore(&re_chan->desc_lock, flags);
ad80da658bbcaaa Xuelin Shi 2015-03-03  134  }
ad80da658bbcaaa Xuelin Shi 2015-03-03  135  

:::::: The code at line 116 was first introduced by commit
:::::: ad80da658bbcaaac1d3617ea6cb0f4d5e16da422 dmaengine: Driver support for FSL RaidEngine device.

:::::: TO: Xuelin Shi <xuelin.shi@freescale.com>
:::::: CC: Vinod Koul <vinod.koul@intel.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
