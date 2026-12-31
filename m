Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798706304;
	b=xgkIXvIMPXWyU5U+b8Mltv/lLcL230MERT1jnSUXp7qFetTp4MbKjx51nmdKcdBpByWj
	 CMQrmHn9FBdDfg2UzTmzntG3uFVDPuz+6dlrbHeijlhsi6hyR9zC2iVzTcdDeJUxSjwYZ
	 3ZMfCW3K84i7E2Pma8pR5vP9DklEcBq/4VielVQDKNzcPQZo+T0KR0MgL+V2/eI/nTacM
	 UMQ3yBf88/oe/b+W4ywFW4zdSuSCljYHvM4S4kKT/Qf2Erp489xpONfk6tPikQEP7SpMr
	 gCTi0s5JDlvfU9FmTnThMtH52DsCYyXHSbEHb3Utd/GRyuKFopNSnFfoyibfV0bwhcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706304;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Vl/L3seCzXAAbHS+MkkMBcdvr7g2bixbkw8B3wDA9Vw=;
	b=XcmfwoA6rZ27OM4fr6iZEva/P2wYT6VgPc5+CeyFmy51zJThVq0V4U0vo7vKfjPfFu9b
	 ezTgPwBvBDIjLcwqb/Qv+i2PxGjB5OMzIFZWRAlzEoLejZWquVtFwnBwldoe85SCieuEA
	 GkGNI5wuZ+a7RnD+s+veewaLHKzmYPaq3mKJLKI8QMeDfqSUDVXobsnCgVKt8/TfJVh7r
	 YqHhf7XW1MVj1zbFBJC38rcf3rMHug/yXoYs/HCqN3RNR988HItUvQd5Q5kvb1ijBy0PH
	 pLDaGTlvOcwPWwuzHklzoOo5QtEHIT4VhWutIxlJYrC+KvBJby8hFaJ98Hu5e7ZXg+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YuzEsfOk;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A04FE606A31F
	for <oe-kbuild-all@lists.linux.dev>; Thu, 31 Dec 2026 08:38:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A04FE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YuzEsfOk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798706304; x=1830242304;
  h=date:from:to:cc:subject:message-id;
  bh=Vl/L3seCzXAAbHS+MkkMBcdvr7g2bixbkw8B3wDA9Vw=;
  b=YuzEsfOkOjfFkt4x9TxVVKRM+9vf8EMpHApLcqrm3Nq9hMS0fHB11ucP
   AsPVeNmzCfiQh5/igqwJgZhJpFARgp2TjR8x/2Vdt3/nF66kyhVK+U6+c
   l74tUo8hKZCr5uGqrF9oVSxVlbgghG0LVgqFIbF2X6eCw6oOmqqriO9BY
   NbNLidhyk2v0NuXQPg+JL9sZmJiqKKp2i+8znzFk+kH3xOgVnxe7M31eh
   Tz31vxVt/6KJU2A2c8SAtAJDflWdn7Vq5b6XXW5y1iz4XHTVespIpfXpN
   eEDtTa3E2b5nLujjEQse9bea5WIAW9xGylfFozoi3RQvo84XOvLfBwTHg
   w==;
X-CSE-ConnectionGUID: 5oVrqpj1QgKUFNcivLgKsg==
X-CSE-MsgGUID: HNJ1snMKQ72smc8und9jIw==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7606841"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7606841"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 00:37:59 -0800
X-CSE-ConnectionGUID: jBjLDuedShq7ME6u4IQdTw==
X-CSE-MsgGUID: sp9HDEcyQm6EuEknFs6t1Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="22603099"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 31 Dec 2026 00:37:57 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjBfX-000000000MD-3Jlk;
	Thu, 31 Dec 2026 08:37:55 +0000
Date: Thu, 31 Dec 2026 09:37:25 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android16-6.12-p3s]
 arch/arm64/kvm/hyp/nvhe/modules.c:276:5: warning: no previous prototype for
 'module_map_module_page'
Message-ID: <20261231092959.J9X6u8LP-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Vincent,

FYI, the error/warning still remains.

tree:   https://android.googlesource.com/kernel/common android16-6.12-p3s
head:   3eabdc1ede08313687006ee04e29aa043b1c4bfa
commit: db8bad4a59d2609e1ec4c6da947554ab51901f4a ANDROID: KVM: arm64: Expose unmap_module_page to modules
date:   1 year, 2 months ago
config: arm64-randconfig-2000-20261231 (https://download.01.org/0day-ci/archive/20261231/20261231092959.J9X6u8LP-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 15.3.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261231/20261231092959.J9X6u8LP-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231092959.J9X6u8LP-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> arch/arm64/kvm/hyp/nvhe/modules.c:276:5: warning: no previous prototype for 'module_map_module_page' [-Wmissing-prototypes]
     276 | int module_map_module_page(u64 pfn, void *va, enum kvm_pgtable_prot prot,
         |     ^~~~~~~~~~~~~~~~~~~~~~
>> arch/arm64/kvm/hyp/nvhe/modules.c:282:5: warning: no previous prototype for 'module_map_module_pages' [-Wmissing-prototypes]
     282 | int module_map_module_pages(u64 pfn, void *va, u64 nr_pages, enum kvm_pgtable_prot prot,
         |     ^~~~~~~~~~~~~~~~~~~~~~~
>> arch/arm64/kvm/hyp/nvhe/modules.c:288:5: warning: no previous prototype for 'module_unmap_module_pages' [-Wmissing-prototypes]
     288 | int module_unmap_module_pages(u64 pfn, void *va, u64 nr_pages)
         |     ^~~~~~~~~~~~~~~~~~~~~~~~~


vim +/module_map_module_page +276 arch/arm64/kvm/hyp/nvhe/modules.c

   275	
 > 276	int module_map_module_page(u64 pfn, void *va, enum kvm_pgtable_prot prot,
   277				   bool is_protected)
   278	{
   279		return __pkvm_map_module_pages(pfn, va, 1, prot, is_protected);
   280	}
   281	
 > 282	int module_map_module_pages(u64 pfn, void *va, u64 nr_pages, enum kvm_pgtable_prot prot,
   283				   bool is_protected)
   284	{
   285		return __pkvm_map_module_pages(pfn, va, nr_pages, prot, is_protected);
   286	}
   287	
 > 288	int module_unmap_module_pages(u64 pfn, void *va, u64 nr_pages)
   289	{
   290		return __pkvm_unmap_module_pages(pfn, va, nr_pages);
   291	}
   292	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
