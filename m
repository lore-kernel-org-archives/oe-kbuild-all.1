Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796718738;
	b=vLUCa91L4D962mvEm1MjY0bH8KgASCEOFjwqCt8W2ENuuabjV4hjKeomqhEX1BDTzkVj
	 CIymPAv5aWPqWVAm8TtdVHN9fS6Mdd4aX7J4MmKacYSLE8kuZNvof0GmApoddlBpiPEwp
	 OEyD8m6pCbnxs5FuWSVnDFq4XKxdJP8llWgAbHvA/zaEr1tEdaC9T1y+6wnH7YKsJGple
	 JM66Ol+W32FBueDXzTMv4vuJ5Ym21rIj2QvCBxb4mRV0sDLy66OgOm0gkH4YWrb1Z68ck
	 3AE5VDlQmcvixuN+Hco6yOauBjFA9ELkO9JeAP05Fiifx6zPfBgGWRlqjJpY24OjfCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718738;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=3VGGDkEW/na2NOLv5Wf8t4xF0pBHcOeKnLyB3q+YUfc=;
	b=r4O1V7ai30ZH5BlMQnmOlpUc+vIsAy+6kXPs0QA6g4s9vo9OPVuQa9ZK8zqrXaqfuyPc
	 Kap2jUyjh14+szgK5uOKna1p74gY2VGWcJdP8U4fXIFSsOP+JefIfS+DU3WHlDqgFb4np
	 NeYdN/ilvtMVb12O/V4/AfEKUZEFvlKd0AFEwtc9lZZgYRHXak4rF7voeJ75WV9UO1y65
	 nnfZ0ynp0VICMPBrPsfWm0hiUCdInp1cwR5znoBkl1Y9BVsGCvTgUMMU/Bl3RqElVnjHL
	 hC6qv+3Q13JEbJPnqFDVNadJ7rNaA/oOaIWzwOAUZQ9Udu2x8T0roFzWzfA60meOeJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="N/n8W3hp";
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5E96606A6B2
	for <oe-kbuild-all@lists.linux.dev>; Tue,  8 Dec 2026 08:32:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5E96606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N/n8W3hp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796718739; x=1828254739;
  h=date:from:to:cc:subject:message-id;
  bh=3VGGDkEW/na2NOLv5Wf8t4xF0pBHcOeKnLyB3q+YUfc=;
  b=N/n8W3hpGkT54S4Vglx0qohvwTLCAeGzeTYnr+2cO3RHuTOmFkwg5Wph
   GO3y0m7sUcQSJVRbhsySh7qw6NhWw5ouZ7ndYA+Cr51N1Npp+nfndWGGO
   7wLOhxjor73zbIBceEag8JvGSrY/PLLeGaJjUbDhsznvemk97gkHVH0bV
   5PLiw1Ahfu+M8o5LB31sC/+AZ47nUWBTMQsD2AtKdX90M5p3wm5YAVJCB
   RibQEPHdD75oqwrnif6H84bHr+KWmiVh5epTknLNqn6zsTA5GkID3SFRg
   MQyisJg1kFh9EC7T/d6LyFlFjlw35Cc0kldUhV03nvRJk2lo2TW/j09RF
   A==;
X-CSE-ConnectionGUID: GN31l8CFTpazmFOv4u7v3w==
X-CSE-MsgGUID: 3yQFgh6TT1uRY+yrKbUIBg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5698863"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5698863"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 00:32:18 -0800
X-CSE-ConnectionGUID: bX/lthlNRneHu/P6dr9FbQ==
X-CSE-MsgGUID: xPY33RDAQmi5ewpgDS66Rg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15218264"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 08 Dec 2026 00:32:16 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaqcQ-000000005pG-0Ivs;
	Tue, 08 Dec 2026 08:32:14 +0000
Date: Tue, 08 Dec 2026 09:32:01 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android14-6.1-2026-03 1/1]
 arch/arm64/kvm/hyp/pgtable.c:1184:18: sparse: sparse: dubious: x & !y
Message-ID: <20261208092702.sLvv9PoN-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Quentin,

FYI, the error/warning was bisected to this commit, please ignore it if it's irrelevant.

tree:   https://android.googlesource.com/kernel/common android14-6.1-2026-03
head:   41c3d72b64ba571b4c90922931260b3105be5e04
commit: b489c53001270b0d70152c82a4d1e0dcc8b4ff21 [1/1] ANDROID: KVM: arm64: Allow setting {P,U}XN in stage-2 PTEs
config: arm64-randconfig-r2304-20261208 (https://download.01.org/0day-ci/archive/20261208/20261208092702.sLvv9PoN-lkp@intel.com/config)
compiler: clang version 16.0.6 (https://github.com/llvm/llvm-project 7cbf1a2591520c2491aa35339f227775f4d3adf6)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261208/20261208092702.sLvv9PoN-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261208092702.sLvv9PoN-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   arch/arm64/kvm/hyp/pgtable.c: note: in included file (through include/linux/random.h, arch/arm64/include/asm/pointer_auth.h, arch/arm64/include/asm/processor.h, include/linux/rcupdate.h, ...):
   arch/arm64/include/asm/archrandom.h:94:33: sparse: sparse: mixing declarations and code
   arch/arm64/include/asm/archrandom.h:97:33: sparse: sparse: mixing declarations and code
   arch/arm64/include/asm/archrandom.h:141:33: sparse: sparse: mixing declarations and code
   arch/arm64/include/asm/archrandom.h:144:33: sparse: sparse: mixing declarations and code
   arch/arm64/kvm/hyp/pgtable.c: note: in included file (through include/linux/kvm_host.h, arch/arm64/include/asm/kvm_pgtable.h):
   include/linux/signal.h:156:1: sparse: sparse: mixing declarations and code
   include/linux/signal.h:156:1: sparse: sparse: mixing declarations and code
   include/linux/signal.h:159:1: sparse: sparse: mixing declarations and code
   include/linux/signal.h:159:1: sparse: sparse: mixing declarations and code
   include/linux/signal.h:162:1: sparse: sparse: mixing declarations and code
   include/linux/signal.h:162:1: sparse: sparse: mixing declarations and code
   include/linux/signal.h:186:1: sparse: sparse: mixing declarations and code
   include/linux/signal.h:186:1: sparse: sparse: mixing declarations and code
   include/linux/signal.h:198:17: sparse: sparse: mixing declarations and code
   include/linux/signal.h:211:17: sparse: sparse: mixing declarations and code
   arch/arm64/kvm/hyp/pgtable.c: note: in included file (through include/linux/kvm_host.h, arch/arm64/include/asm/kvm_pgtable.h):
   include/linux/mm.h:160:17: sparse: sparse: mixing declarations and code
   include/linux/mm.h:163:17: sparse: sparse: mixing declarations and code
   include/linux/mm.h:166:17: sparse: sparse: mixing declarations and code
   include/linux/mm.h:169:17: sparse: sparse: mixing declarations and code
   include/linux/mm.h:172:17: sparse: sparse: mixing declarations and code
>> arch/arm64/kvm/hyp/pgtable.c:1184:18: sparse: sparse: dubious: x & !y
--
   arch/arm64/kvm/hyp/nvhe/../pgtable.c: note: in included file (through include/linux/random.h, arch/arm64/include/asm/pointer_auth.h, arch/arm64/include/asm/processor.h, include/linux/rcupdate.h, ...):
   arch/arm64/include/asm/archrandom.h:94:33: sparse: sparse: mixing declarations and code
   arch/arm64/include/asm/archrandom.h:97:33: sparse: sparse: mixing declarations and code
   arch/arm64/include/asm/archrandom.h:141:33: sparse: sparse: mixing declarations and code
   arch/arm64/include/asm/archrandom.h:144:33: sparse: sparse: mixing declarations and code
   arch/arm64/kvm/hyp/nvhe/../pgtable.c: note: in included file (through include/linux/kvm_host.h, arch/arm64/include/asm/kvm_pgtable.h):
   include/linux/signal.h:156:1: sparse: sparse: mixing declarations and code
   include/linux/signal.h:156:1: sparse: sparse: mixing declarations and code
   include/linux/signal.h:159:1: sparse: sparse: mixing declarations and code
   include/linux/signal.h:159:1: sparse: sparse: mixing declarations and code
   include/linux/signal.h:162:1: sparse: sparse: mixing declarations and code
   include/linux/signal.h:162:1: sparse: sparse: mixing declarations and code
   include/linux/signal.h:186:1: sparse: sparse: mixing declarations and code
   include/linux/signal.h:186:1: sparse: sparse: mixing declarations and code
   include/linux/signal.h:198:17: sparse: sparse: mixing declarations and code
   include/linux/signal.h:211:17: sparse: sparse: mixing declarations and code
   arch/arm64/kvm/hyp/nvhe/../pgtable.c: note: in included file (through include/linux/kvm_host.h, arch/arm64/include/asm/kvm_pgtable.h):
   include/linux/mm.h:160:17: sparse: sparse: mixing declarations and code
   include/linux/mm.h:163:17: sparse: sparse: mixing declarations and code
   include/linux/mm.h:166:17: sparse: sparse: mixing declarations and code
   include/linux/mm.h:169:17: sparse: sparse: mixing declarations and code
   include/linux/mm.h:172:17: sparse: sparse: mixing declarations and code
>> arch/arm64/kvm/hyp/nvhe/../pgtable.c:1184:18: sparse: sparse: dubious: x & !y

vim +1184 arch/arm64/kvm/hyp/pgtable.c

  1176	
  1177	int kvm_pgtable_stage2_relax_perms(struct kvm_pgtable *pgt, u64 addr,
  1178					   enum kvm_pgtable_prot prot)
  1179	{
  1180		int ret;
  1181		u32 level;
  1182		kvm_pte_t set = 0, clr = 0;
  1183	
> 1184		if (prot & !KVM_PGTABLE_PROT_RWX)
  1185			return -EINVAL;
  1186	
  1187		if (prot & KVM_PGTABLE_PROT_R)
  1188			set |= KVM_PTE_LEAF_ATTR_LO_S2_S2AP_R;
  1189	
  1190		if (prot & KVM_PGTABLE_PROT_W)
  1191			set |= KVM_PTE_LEAF_ATTR_LO_S2_S2AP_W;
  1192	
  1193		if (prot & KVM_PGTABLE_PROT_X)
  1194			clr |= KVM_PTE_LEAF_ATTR_HI_S2_XN;
  1195	
  1196		ret = stage2_update_leaf_attrs(pgt, addr, 1, set, clr, NULL, &level);
  1197		if (!ret)
  1198			kvm_call_hyp(__kvm_tlb_flush_vmid_ipa, pgt->mmu, addr, level);
  1199		return ret;
  1200	}
  1201	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
