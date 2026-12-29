Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798504603;
	b=pLR0PpCDrbLouNkVud5b02qKuFVSy3vcknNF05ZMr1FQC95nJKqat3rel1TnRBoNGrHH
	 +NSs90rVRl9ugx74vOM33xMvJWrCoHVjE/0qYiJou8H6vbDOiAupiXzCHVpgHXeyfpxoL
	 tS4Hxk1o1hgJS/ekaeSniYxx85qGN4tNkL1G6NAPuU0b7jOT1Pp38t0qBscQ/tFA5gtiW
	 WoVCot1NCJ4qb7tuPHogVcgsYRdnKYeHLrnnzl2CWsINn9+ACXph7dQ9QDQW1WEVW6XPm
	 kP1L9MK7beKBrkw8TqRMFnL1fh567z6OYmstD+uwxXCrGzk9TbZewD792q6pFo8Vbzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798504603;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=kAAYTjnDVfPpt4jLlPW1wQXIRzUQYWkteOwgCT/qxMU=;
	b=O6AO0W37r/Z34eNf2cAlkrgeEwXRTvJSzIYnmBIacUN4ejFk6e1W/6mdEjsNWp4eXBvO
	 tP5RwOiQ8rhXyIPyhvObgEDcI99OKMYIFRR2B0YucZQUD8L6EDZDg421y6AWoEjt52HRP
	 Sv2MjUKjc13slyPuenjJCi9z/Ji9VRMSMMozd/cAt2XOcsKI8tmUBPkbUs1ABhay+s+2B
	 6Bfz+6s3xWOp340SD06TJD9IeiQln7xTNoBTiennExpozfzacuHdrAQpH9TJXMBxa4qRg
	 /jgap6NBG2wHLZDJGH5jH28MabFTWcDbSfnVqMH7WVFiIo5zUgoUPoAPLM/S+ChRTyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ed4ZK+qi;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45E84606A31F
	for <oe-kbuild-all@lists.linux.dev>; Tue, 29 Dec 2026 00:36:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45E84606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ed4ZK+qi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798504602; x=1830040602;
  h=date:from:to:cc:subject:message-id;
  bh=kAAYTjnDVfPpt4jLlPW1wQXIRzUQYWkteOwgCT/qxMU=;
  b=Ed4ZK+qiZ9ncSfY1vT4v5QOz3ixEuDC+asjcsFFcIdScp96uj1Y5OWJB
   LGotzzJjLUrfQqIdKHDOG51EXbAM92x2ICEOhm+e2pujFnNK0ePBOTIge
   SM9J0S0gqwJxMrmLyeUvhvdplCmmSZWh5xVAGQ7oxxUpx2Ia2+MAu5Nfj
   PaDH/Q+NrKhD+lteW3iCj/rVQ6g6+6KRtcE9jDt9VaMlb95SHdOGfdbgD
   tNZn80sp0+aYY2NWEs97e1tIyR5p958YpG/ViCHCYgF5v1fGLPQxpE2lB
   T8Wnk7fnzkHw1Lfiz9lpBGBQu+JWazqUKGpfiKGVneCyi6VZT100sVkCc
   w==;
X-CSE-ConnectionGUID: qrTM4WFfQfaCTJLmyGoCUQ==
X-CSE-MsgGUID: qZMGOHLTSsCnbvljjARASg==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7477632"
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="7477632"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 16:36:41 -0800
X-CSE-ConnectionGUID: F3jMrp3QSw6BBYfzVkZe1w==
X-CSE-MsgGUID: GtYg0mypQWKCocDs//aP2w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="20645696"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 28 Dec 2026 16:36:40 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiLCg-000000003z9-0h5D;
	Tue, 29 Dec 2026 00:36:38 +0000
Date: Tue, 29 Dec 2026 01:36:19 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android18-7.3]
 arch/arm64/kvm/hyp/nvhe/iommu.c:442:15: error: no member named 'pgsize' in
 'struct iommu_iotlb_gather'
Message-ID: <20261229013507.LUWSITIe-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android18-7.3
head:   af63e347589d2845d9db5a2775388cdc966b2a12
commit: c2486992b82129fa1e3d2d1441f3b73d8cf9f25d BACKPORT: ANDROID: KVM: arm64: iommu: support iommu_iotlb_gather
date:   4 weeks ago
config: arm64-randconfig-2005-20261228 (https://download.01.org/0day-ci/archive/20261229/20261229013507.LUWSITIe-lkp@intel.com/config)
compiler: clang version 20.1.8 (https://github.com/llvm/llvm-project 87f0227cb60147a26a1eeb4fb06e3b505e9c7261)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261229/20261229013507.LUWSITIe-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261229013507.LUWSITIe-lkp@intel.com/

All errors (new ones prefixed by >>):

>> arch/arm64/kvm/hyp/nvhe/iommu.c:442:15: error: no member named 'pgsize' in 'struct iommu_iotlb_gather'
     442 |         if ((gather->pgsize && gather->pgsize != size) ||
         |              ~~~~~~  ^
   arch/arm64/kvm/hyp/nvhe/iommu.c:442:33: error: no member named 'pgsize' in 'struct iommu_iotlb_gather'
     442 |         if ((gather->pgsize && gather->pgsize != size) ||
         |                                ~~~~~~  ^
>> arch/arm64/kvm/hyp/nvhe/iommu.c:443:6: error: call to undeclared function 'iommu_iotlb_gather_is_disjoint'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     443 |             iommu_iotlb_gather_is_disjoint(gather, iova, size))
         |             ^
   arch/arm64/kvm/hyp/nvhe/iommu.c:443:6: note: did you mean 'iommu_iotlb_gather_init'?
   include/linux/iommu.h:1430:20: note: 'iommu_iotlb_gather_init' declared here
    1430 | static inline void iommu_iotlb_gather_init(struct iommu_iotlb_gather *gather)
         |                    ^
   arch/arm64/kvm/hyp/nvhe/iommu.c:446:10: error: no member named 'pgsize' in 'struct iommu_iotlb_gather'
     446 |         gather->pgsize = size;
         |         ~~~~~~  ^
>> arch/arm64/kvm/hyp/nvhe/iommu.c:447:2: error: call to undeclared function 'iommu_iotlb_gather_add_range'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     447 |         iommu_iotlb_gather_add_range(gather, iova, size);
         |         ^
   arch/arm64/kvm/hyp/nvhe/iommu.c:447:2: note: did you mean 'iommu_iotlb_gather_add_page'?
   include/linux/iommu.h:1434:20: note: 'iommu_iotlb_gather_add_page' declared here
    1434 | static inline void iommu_iotlb_gather_add_page(struct iommu_domain *domain,
         |                    ^
   5 errors generated.


vim +442 arch/arm64/kvm/hyp/nvhe/iommu.c

   433	
   434	void pkvm_iommu_iotlb_gather_add_page(struct kvm_hyp_iommu_domain *domain,
   435					      struct iommu_iotlb_gather *gather,
   436					      unsigned long iova, size_t size)
   437	{
   438		/*
   439		 * As iommu_iotlb_gather_add_page(): a page disjoint from the gathered
   440		 * range, or of another size, flushes it first.
   441		 */
 > 442		if ((gather->pgsize && gather->pgsize != size) ||
 > 443		    iommu_iotlb_gather_is_disjoint(gather, iova, size))
   444			pkvm_iommu_iotlb_sync(domain, gather);
   445	
   446		gather->pgsize = size;
 > 447		iommu_iotlb_gather_add_range(gather, iova, size);
   448	}
   449	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
