Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078671;
	b=mbyhzd0OR0cLPPbYS6eLB02TUZLjeC85TGiiyfPbLEdUuLqSvWPKBJzU/qL2c8Qneyga
	 KXIAw3Kk1FSXIDeNIDfbSLUHwhAkZdYTsAg/ynoisGPXI6ieklpVp+QBeWIWewQB1vgdW
	 VkAu1p3kZ4yaVaCBkqWnC35TVidp2mbU5fHR6dJ2Ub1iO4rDse8JP9zWZTqEaRbDdcgyh
	 h0JdVoC+8pYP1Me+1tlobHJPcEoik9GW6mfgQsROPwbDoiv8oGeiPOLfKzTDYsNNQjSl/
	 4ozvnF7GemNtRTwAri4D8PzSI7pYc+SnuOZ7ulDS0F3ZyMtemTJ5QCscDLOxC3FBt1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078671;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=yVDfybZn2Osbfr9dAoW/cV6YHTnHxqlLhxnJ7VBwPls=;
	b=bVEId30yW7UBydyjiwdcRjxxKothbRT+osJS2SmC8cOkBxQo03RSMIi5gFAz7o27W4sQ
	 33v0zumXZp7jyvzOwlRj5WID5xGsxo3aaMX8gSFMKKJt1+Hpr5qz4mpu+/FhsufaNRmIn
	 t8rXkuSzl3CyvFEMB/ReM46RMhKL8ed66igntdGeztM73bUM3PCFHWdcVthR9chhQYcIV
	 LrohK1YO57SAVarRBQsKqIfbiZ53e/QOa9LnKFuITSbb0yjdAS6Oky3KEiB9/gvRY9qHt
	 mLUxoxsH56iF4TBr3xU/435kJxBeJNj7YBPBW00AcLRDE1u5lBsG000r6udMQcHLgUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dm2sIJfx;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DED91606A31A
	for <oe-kbuild-all@lists.linux.dev>; Thu, 24 Dec 2026 02:17:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DED91606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dm2sIJfx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798078671; x=1829614671;
  h=date:from:to:cc:subject:message-id;
  bh=yVDfybZn2Osbfr9dAoW/cV6YHTnHxqlLhxnJ7VBwPls=;
  b=dm2sIJfx+xHULHTHLF48lA3Ls8YxBpTmJn22+2l+YqvdwLqXxBcqJW4X
   2nCpjtcPl7aJ0PCrykzbyKJ0hMHxZtomEh6S7Uf76XIWr00gACnalXvoA
   4CSfzkzghsB0whun5JgifZyC1SM94aAxEfJ+CFXGCacw8BAGOCngvlEO1
   3+arVAndrazfAYHpQf057cLSpWHP1HaJMddT3eXBAW3T6aT2KETvRT04e
   tw3fr5fvfqJhoC3LFsTolhmkz5zH9OiETgpXl2nZirhegRFRsPWQBUP1w
   8DaLG80oCzhhWydP4p7YKo/AaX7FxqkZXLVEhH5J7HkNJmX3yTnuTmbV7
   g==;
X-CSE-ConnectionGUID: Mll4c9yvRRSyHMIE5QCJpQ==
X-CSE-MsgGUID: k6vtddGNQBeRLZyZZ1iJCg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7196064"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7196064"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 18:17:50 -0800
X-CSE-ConnectionGUID: wiRop2EtSk6J8xrfMs/Bsw==
X-CSE-MsgGUID: YZ/fiA8BTaWZ8IQD/3QuXA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="16262212"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 23 Dec 2026 18:17:49 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgYOo-000000001dR-3hOK;
	Thu, 24 Dec 2026 02:17:46 +0000
Date: Thu, 24 Dec 2026 03:17:04 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android16-6.12-2026-09 1/1]
 arch/arm64/kvm/mmu.c:2012:5: sparse: sparse: symbol 'pkvm_mem_abort_prefault'
 was not declared. Should it be static?
Message-ID: <20261224031050.X7pGOKIj-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android16-6.12-2026-09
head:   50332bd6375296561c5a8f788aff0c19bd14f894
commit: 3fc1e219027721249a621d54449e0f3db624b655 [1/1] ANDROID: KVM: arm64: Introduce kvm-arm.protected_prefault parameter
config: arm64-randconfig-r2311-20261223 (https://download.01.org/0day-ci/archive/20261224/20261224031050.X7pGOKIj-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 11.5.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224031050.X7pGOKIj-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261224031050.X7pGOKIj-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   arch/arm64/kvm/mmu.c:313:1: sparse: sparse: symbol 'kvm_pinned_pages_insert' was not declared. Should it be static?
>> arch/arm64/kvm/mmu.c:2012:5: sparse: sparse: symbol 'pkvm_mem_abort_prefault' was not declared. Should it be static?
   arch/arm64/kvm/mmu.c:145:25: sparse: sparse: context imbalance in 'kvm_mmu_split_huge_pages' - unexpected unlock

vim +/pkvm_mem_abort_prefault +2012 arch/arm64/kvm/mmu.c

  2011	
> 2012	int pkvm_mem_abort_prefault(struct kvm_vcpu *vcpu, phys_addr_t fault_ipa,
  2013				    struct kvm_memory_slot *memslot)
  2014	{
  2015		phys_addr_t memslot_start = memslot->base_gfn << PAGE_SHIFT;
  2016		size_t size = (1 << pkvm_prefault) << PAGE_SHIFT;
  2017	
  2018		fault_ipa = ALIGN_DOWN(fault_ipa, size);
  2019		if (fault_ipa < memslot_start) {
  2020			size -= memslot_start - fault_ipa;
  2021			fault_ipa = memslot_start;
  2022		}
  2023	
  2024		return pkvm_mem_abort(vcpu, fault_ipa, size, memslot);
  2025	}
  2026	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
