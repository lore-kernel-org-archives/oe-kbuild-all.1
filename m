Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798060000;
	b=RbXH/hYCKeh/ijEF7wniC2HVeyQ4LFms1DKpGsXZbUQUov9CiKN2rIKoGGm8h+XfBoPM
	 uPDkaE9btA8X66fuFhmUGWBVTqYME6Y3i7uwmScJniZWzHW0FB5isKhg2Yz/8ynBa1LKs
	 nswg5IL9G+S0z7hhwVyA/bFuJ4d+X6OEDIhl78Q21tzdRISgKeINKRJ+Qdv9quMFirrng
	 8O/Hf3AQO/IsYXzgzgasYtyvSxtBvJjr0lE3BrI0wI8Xk5dn7U1IlS8YuV5/RyWPV1MTv
	 ROPZynd8dHZjvLxzChW5yebqYwF3kv/vbyTjkGnJpQcQKuPrMmtb0xhs/7elMIg553A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798060000;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=U+1lcyKpbXQfv9/DdhmugXt2l7AB0wF/C0J0BGWIbUM=;
	b=L/G00LUivdVRc+J4c4MNK+eVy86PFVSepyqHfLqg1s5cIcBuqT7g7OJbRVkeWYn31TIh
	 MFpjjvEYvDsvZTEawoxFSSAAaLxyOsOxa4aB/pHe6WLi6kzUNwvPc8XDPiY/O8olpj1V0
	 MCEbBNTQmXNeld4Z77eYAO3bpGt3rJj+N593s0vLk2fQr+Kbd5v1b1nCemQUtAZGr22Ux
	 hge4cFDFZfIA9v95M3C/ntA9mkeylJt+vvmjo4rB9iKYRWwWuODjs5BXLQowrQo9pkcsr
	 PGe0ab0dVtzH3xY0DY32WoW5oMbps3qgy3MKhNEVIkFC1s2c6G4qrDgiePuH3LRWk1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PHmZcCHu;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6A14606A31F
	for <oe-kbuild-all@lists.linux.dev>; Wed, 23 Dec 2026 21:06:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6A14606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PHmZcCHu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798060000; x=1829596000;
  h=date:from:to:cc:subject:message-id;
  bh=U+1lcyKpbXQfv9/DdhmugXt2l7AB0wF/C0J0BGWIbUM=;
  b=PHmZcCHuLzhLjxqzRej/W3ySQyCmY5fCcH/mnaIBIwtmSn3pzdGm8oQx
   OLEQ5KDzdBZgV6R8Up4RwzU/VW0xtWVbHKudAO4w/Hosjo6Uhg0g/2rhe
   4QtXWguMxfCk/fbJpmH6+Qu5rLW7DB+eumg6jgq+3JGOSoGxDAzbCkwQE
   EVZ1J8kE26BHg602n9ZEIoiV5z1m0xlxxedvKHvTrkCJJDmuaL5Cj8Enz
   lBfN+THZy4Y3933GOuP3CqCEQpYHYsX6iRob3mb6lhzq8Kt8ZjsoRkkq/
   MF2tUazs6/UeaHpallZ/B7/ET8GEmPXsJnYNuTYFbK+Hkn9B5oiLa6zIc
   A==;
X-CSE-ConnectionGUID: nJLw8fhhS4SpLWbMkBVPDw==
X-CSE-MsgGUID: iwPtgH+WT3qX3E7McqjrnA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7064918"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7064918"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 13:06:39 -0800
X-CSE-ConnectionGUID: j484SbfxRX2YZ8xq1d+JlA==
X-CSE-MsgGUID: jfiI56yPTaSOmzvDPucV5w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="19141488"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 23 Dec 2026 13:06:38 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgTXg-000000001TR-0hPg;
	Wed, 23 Dec 2026 21:06:36 +0000
Date: Wed, 23 Dec 2026 22:06:18 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android15-6.6 18/18]
 arch/arm64/kvm/hyp/nvhe/iommu/iommu.c:55:5: sparse: sparse: symbol
 'kvm_iommu_refill' was not declared. Should it be static?
Message-ID: <20261223220119.6L7Weu7O-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android15-6.6
head:   24ed9ed6cd5a870ca1d9053c5df39830c31aa767
commit: be3195fe7b08b042aca453d795a8d0afede4d2a4 [18/18] ANDROID: KVM: arm64: iommu: Use unified allocator interface
config: arm64-randconfig-r2311-20261223 (https://download.01.org/0day-ci/archive/20261223/20261223220119.6L7Weu7O-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 11.5.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261223/20261223220119.6L7Weu7O-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261223220119.6L7Weu7O-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> arch/arm64/kvm/hyp/nvhe/iommu/iommu.c:55:5: sparse: sparse: symbol 'kvm_iommu_refill' was not declared. Should it be static?
>> arch/arm64/kvm/hyp/nvhe/iommu/iommu.c:60:6: sparse: sparse: symbol 'kvm_iommu_reclaim' was not declared. Should it be static?
>> arch/arm64/kvm/hyp/nvhe/iommu/iommu.c:65:5: sparse: sparse: symbol 'kvm_iommu_reclaimable' was not declared. Should it be static?
   arch/arm64/kvm/hyp/nvhe/iommu/iommu.c:99:21: sparse: sparse: Using plain integer as NULL pointer

vim +/kvm_iommu_refill +55 arch/arm64/kvm/hyp/nvhe/iommu/iommu.c

    54	
  > 55	int kvm_iommu_refill(struct kvm_hyp_memcache *host_mc)
    56	{
    57		return refill_hyp_pool(&iommu_host_pool, host_mc);
    58	}
    59	
  > 60	void kvm_iommu_reclaim(struct kvm_hyp_memcache *host_mc, int target)
    61	{
    62		reclaim_hyp_pool(&iommu_host_pool, host_mc, target);
    63	}
    64	
  > 65	int kvm_iommu_reclaimable(void)
    66	{
    67		return hyp_pool_free_pages(&iommu_host_pool);
    68	}
    69	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
