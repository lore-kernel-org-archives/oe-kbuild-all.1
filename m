Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556598;
	b=aEZEH+751hKIObC7Z0HOxlCEd1VeEifjMaFbSJy1Eu8Rayzk/ksxMezrQy59MiOQEpwO
	 OcG7W5IUtdI509+aC/CbfQBLhhYKzZlCiR/ZSVatG9nKM6J5ti+Ew8fl4Mbpq5mCEg1mF
	 DgDIJMIzxigzXVlfy0LFQukcJKH4oR5qNuOMwov1aQGggnqD8NycZ5FjWEhYldrhGT/v3
	 s/JweM2yP0lPslPW/NqGsy+VaR1eA4ts/3TsgAXX86Z08y7+LlACcwzCzHKGeFQWhKZs+
	 axJCR++9yMJcLJ72C8dGQJOjcGkiE1T2u21u9/z1jRl55/nxGooHoya0T6B0bbyCScA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556598;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=JPqaYReXWMjwBEjUDrlNuE5wb/hNJjnU/Z5vDDUAE8o=;
	b=ddc0gvAXazjtz1WKpph9nF38vVxcZmBD82lp04oReWGM9n+yDX/M6u3cvAFmIMDnqFvj
	 rNbwzJ874gxtimdHcCBJPZI7vkZzuBmmZR+WQNpAcIGy/cyjygW6LN0XVQPAU4MDMpUNO
	 B/dqAOFAmBZz7Vr8O9SW+NBqqMEb4jueriMaVCxPpRAnS6i5ehuOW6ST+fdhxW1Hx2Tzm
	 hlakvNEGZcTX0JjbC7/LtLyXNonz1fVV0SbktPHi3cwDkbu29T4DNJOE7L6Rb4dRPbyR5
	 jj5rLjZFjhHfjV3lXmNtDaiYpHpc1QIZQKxwPDBV/geDXtOFR41T59npeGY7skZVjxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NWDhMn+P;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72BDF606A336
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 11:29:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72BDF606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NWDhMn+P
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556598; x=1828092598;
  h=date:from:to:cc:subject:message-id;
  bh=JPqaYReXWMjwBEjUDrlNuE5wb/hNJjnU/Z5vDDUAE8o=;
  b=NWDhMn+P0U6AP/cL90//9RBkhtaLVd2rtAzTOUXaCzdW+6cgz7KidL1N
   WC/7RsiuFAb9ypHHc6EZ0jrWO1Ug+yMNqtMFZpQByvIerN7yp9Sy7cn0f
   jkS2PHDSBUY5u98yAwCMGoYN3bXTnEvm9CWEXKuILztyrRN975GhRrhz+
   sqaU67939PejH6lsRa3nnVQYWnQhQiPGPjmsm4pO3Fbx0f53WMElLS0wk
   pq5esExlU6jS0LwjDRR83bVVrRrUTzLHW5wym/xGuG9TtZBLJhaX0DCoq
   6ABY2Oi4SxWkaT4xlhX829ZmQHJLlgaRmN4FG+GoJVtZqtuel4dQBNykm
   w==;
X-CSE-ConnectionGUID: y2Rqrh7YSEyJW6eCcXVeWg==
X-CSE-MsgGUID: z06lFby9RtixaOio88h/jQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5455578"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5455578"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:29:57 -0800
X-CSE-ConnectionGUID: YL7JeljhSziuAW6B1Vd6rg==
X-CSE-MsgGUID: oqmAXBRURkyOF8COzDR4KA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14693620"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 06 Dec 2026 03:29:56 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaARF-000000004y6-3Oqc;
	Sun, 06 Dec 2026 11:29:53 +0000
Date: Sun, 06 Dec 2026 12:29:16 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android16-6.12 1/1]
 arch/arm64/kvm/hyp/nvhe/power/scmi.c:215:36: sparse: sparse: incorrect type
 in assignment (different address spaces)
Message-ID: <20261205181344.14aptJqd-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android16-6.12
head:   a1937e6fef34d96ccbd14616597e1909310c6bfa
commit: 220be807706d350ba6a1f17f0a3586269d844eda [1/1] BACKPORT: FROMLIST: KVM: arm64: pkvm: Support SCMI power domain
config: arm64-randconfig-r2300-20261205 (https://download.01.org/0day-ci/archive/20261205/20261205181344.14aptJqd-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205181344.14aptJqd-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261205181344.14aptJqd-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> arch/arm64/kvm/hyp/nvhe/power/scmi.c:215:36: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected void [noderef] __iomem *shmem @@     got void * @@
   arch/arm64/kvm/hyp/nvhe/power/scmi.c:215:36: sparse:     expected void [noderef] __iomem *shmem
   arch/arm64/kvm/hyp/nvhe/power/scmi.c:215:36: sparse:     got void *

vim +215 arch/arm64/kvm/hyp/nvhe/power/scmi.c

   191	
   192	int pkvm_init_scmi_pd(struct kvm_power_domain *pd,
   193			      const struct kvm_power_domain_ops *ops)
   194	{
   195		int ret;
   196	
   197		if (!IS_ALIGNED(pd->arm_scmi.shmem_base, PAGE_SIZE) ||
   198		    pd->arm_scmi.shmem_size < PAGE_SIZE) {
   199			return -EINVAL;
   200		}
   201	
   202		if (!scmi_channel.shmem) {
   203			unsigned long shmem;
   204	
   205			/* FIXME: Do we need to mark those pages shared in the host s2? */
   206			ret = __pkvm_create_private_mapping(pd->arm_scmi.shmem_base,
   207							    pd->arm_scmi.shmem_size,
   208							    PAGE_HYP_DEVICE,
   209							    &shmem);
   210			if (ret)
   211				return ret;
   212	
   213			scmi_channel.smc_id = pd->arm_scmi.smc_id;
   214			scmi_channel.shmem_pfn = hyp_phys_to_pfn(pd->arm_scmi.shmem_base);
 > 215			scmi_channel.shmem = (void *)shmem;

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
