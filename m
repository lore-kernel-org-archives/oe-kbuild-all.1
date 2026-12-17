Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480105;
	b=HBFuplPugGDZ7nlfVMhoVYpn0VvHNuHAPnKG/lACUrHMVglSWb6YTHTgF+NXzclklKZV
	 1V4E5km4GwyVeUrf1agKLWHnHBentQxluFgEkZrN9vOIrC4s++tMBklZJtArSe5nvlt6B
	 GVlju15C8rGHBPnYiBySvtHzJcVEjeTi4M2n53xPQMbUk9uAUq0PEUPthvkzu0t1e8WK+
	 /HNML0erxIYieeVKVOw0/YGJBKbgBI8+88UH8MpXQHz2DgkSWsIiDeOPH5URnDkmdosa+
	 lpb6wx1S4O5M5S2kMvm9s4UuANzkMZhi94WTDlhX2kSNcPjFWnqVxZLXeicDalxiziw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480105;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=LAHUFnJbnpGHV7x5D3IIdf1uq7A7LtBBIKD4j+Wl8w8=;
	b=l42ylGdnONC0Q7hQ20IWUdRuEggVKSdc1AbRaavHHko9tSwIEK6UzgSVFPRA1ous7WtU
	 /hxidcDKyG1zQrNGh0y1lBQ2Dn4365WCjLoJCXrT2Eij0vGm1agUQY3WEvbENS9R0gKrT
	 r9Eb/m/l7gmrodmn7ZxqzAw3UdmXHYrPZ0cb0nDE/Jk1KpZfAGPcDdrkrTeTA5TJhhmMj
	 E27WDfCRBwpPhAs8JpJz+3wzIHHi2Z4/J6iCYO1yrw6fC8cB/m+Jaz/IhHsj7vW1GG2ri
	 D/lD5ZnMx5D34dTUTPsD6ULDRopcpsUkpmae9wJwkDA+RLHePhDcv+LVNjg+Vrb4pWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gEOJ5ZHj;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFBA0606A322
	for <oe-kbuild-all@lists.linux.dev>; Thu, 17 Dec 2026 04:01:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFBA0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gEOJ5ZHj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797480105; x=1829016105;
  h=date:from:to:cc:subject:message-id;
  bh=LAHUFnJbnpGHV7x5D3IIdf1uq7A7LtBBIKD4j+Wl8w8=;
  b=gEOJ5ZHje2Uo6ciRVPO1MRSioWebnJo0ihor0D+O6CLHGIa3tvtBjAAW
   YKAd/sOqN1TWKTjoMaZkfRLhtK+I5ycN65kUqgWSekbKUj9XwA1uGMRzG
   XXit0ZsmzIeTjkYnSXTSKp4o1mBfG7bHZZsE0WoEGIbi0tqWPW9pqZZ8u
   qaLVqO9MZUI71BrtlVHw+BZzm8Y/yBXf/KytI6ZepBGuJdEzKz9npO1FM
   ZR0OShw6+mhy3ZAda2aAWBYjU1YfvRZLWBv01ORJFk8VBqVCkNPCbuKX2
   LPZoTpc9SP7C1Pf45SFVJbmzj4Dvo9I/drjJkc/FvhPBKkaRUGvkP7Xt1
   Q==;
X-CSE-ConnectionGUID: 5UJoPTzAQAKj1mWv0OhkfQ==
X-CSE-MsgGUID: I6a5wJKoTwqBGuBBTwhVhA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6593496"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6593496"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 20:01:44 -0800
X-CSE-ConnectionGUID: mD1qB0vLTfKQj5uum3LFGg==
X-CSE-MsgGUID: I5YwgUVTTdezZ4NbzH072g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="19190751"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 16 Dec 2026 20:01:42 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xe2gW-0000000041t-0UoL;
	Thu, 17 Dec 2026 04:01:40 +0000
Date: Thu, 17 Dec 2026 05:01:35 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android17-6.18 11/11]
 drivers/iommu/intel/iommu.c:3866:75: sparse: sparse: incorrect type in
 argument 6 (different base types)
Message-ID: <20261217045907.FuDJWnuE-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android17-6.18
head:   2541bd86a54a17b951edd5c36b568fa40224ee51
commit: 8b8d3297e39418f542b6e947ffddafab5698dbc1 [11/11] ANDROID: iommu/vt-d: pKVM: Hypercalls for domain pagetable management
config: x86_64-randconfig-r2309-20261217 (https://download.01.org/0day-ci/archive/20261217/20261217045907.FuDJWnuE-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261217/20261217045907.FuDJWnuE-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261217045907.FuDJWnuE-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/iommu/intel/iommu.c:3866:75: sparse: sparse: incorrect type in argument 6 (different base types) @@     expected int gfp @@     got restricted gfp_t [usertype] gfp @@
   drivers/iommu/intel/iommu.c:3866:75: sparse:     expected int gfp
   drivers/iommu/intel/iommu.c:3866:75: sparse:     got restricted gfp_t [usertype] gfp
   drivers/iommu/intel/iommu.c:3992:13: sparse: sparse: context imbalance in 'intel_iommu_enforce_cache_coherency_fs' - wrong count at exit
   drivers/iommu/intel/iommu.c:4012:13: sparse: sparse: context imbalance in 'intel_iommu_enforce_cache_coherency_ss' - wrong count at exit

vim +3866 drivers/iommu/intel/iommu.c

  3830	
  3831	static int intel_iommu_map(struct iommu_domain *domain,
  3832				   unsigned long iova, phys_addr_t hpa,
  3833				   size_t size, int iommu_prot, gfp_t gfp)
  3834	{
  3835		struct dmar_domain *dmar_domain = to_dmar_domain(domain);
  3836		u64 max_addr;
  3837		int prot = 0;
  3838	
  3839		if (iommu_prot & IOMMU_READ)
  3840			prot |= DMA_PTE_READ;
  3841		if (iommu_prot & IOMMU_WRITE)
  3842			prot |= DMA_PTE_WRITE;
  3843		if (dmar_domain->set_pte_snp)
  3844			prot |= DMA_PTE_SNP;
  3845	
  3846		max_addr = iova + size;
  3847		if (dmar_domain->max_addr < max_addr) {
  3848			u64 end;
  3849	
  3850			/* check if minimum agaw is sufficient for mapped address */
  3851			end = __DOMAIN_MAX_ADDR(dmar_domain->gaw) + 1;
  3852			if (end < max_addr) {
  3853				pr_err("%s: iommu width (%d) is not "
  3854				       "sufficient for the mapped address (%llx)\n",
  3855				       __func__, dmar_domain->gaw, max_addr);
  3856				return -EFAULT;
  3857			}
  3858			dmar_domain->max_addr = max_addr;
  3859		}
  3860		/* Round up size to next multiple of PAGE_SIZE, if it and
  3861		   the low bits of hpa would take us onto the next page */
  3862		size = aligned_nrpages(hpa, size);
  3863	
  3864		if (pkvm_enabled())
  3865			return pkvm_domain_map(dmar_domain, iova >> VTD_PAGE_SHIFT,
> 3866					       hpa >> VTD_PAGE_SHIFT, size, prot, gfp);
  3867	
  3868		return domain_map(dmar_domain, iova >> VTD_PAGE_SHIFT,
  3869				  hpa >> VTD_PAGE_SHIFT, size, prot, gfp);
  3870	}
  3871	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
