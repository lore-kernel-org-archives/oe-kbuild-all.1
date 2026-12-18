Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593822;
	b=cFAdiKsyctgT9PqA/FolhsWktbaiVFoYw2HXYi6Pe0en51Ba9I4igHHGPMEsSdzcc5qO
	 69yAjcIpTP0j82t+MLsNzZox/yE+65jEmcGO+IRp3ERzckWKrCL2kAEpRI9V2CSNgpy4A
	 2Q+tMLtGBRQtFH1QvXCAPDh0ffA70TBXRX7O1M/n+5a5qiuGotyaypCLFPOYY1EH6VGxy
	 /jFZH/7iyINEtJYspCOsEtIRYLr0wA2UeKRwuMvjFBlCrkVrk4oObMtaSipZteEva4x3+
	 ZbJKmli6c41EittoRETuQs7ywPFXJi09z8OvoxQ4AfJHD0cOpQc3ohZFBOXh/eMjmoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593822;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=YUdraId2qNln6lsdaZcpxxqsRJqX9iZSm+6lNpK/BrE=;
	b=Hg1lHJU7uFD8UrBcJH+8lOWKVKnM2rF1eb26bTizoN1lS997p5eJcgtIiIHKYLBWNZLE
	 LPYlXZ0x2O944nUY84LVNMGlmxeYiE4w9FsO+K/5EAjvun9GbyTccYowue+X2HEXHIA3D
	 bAh8Q+Z4GyL9I+WMN+IhZ6CYXL7wetIej0b5oVkhDjeof4FPoFjIIKs4uaDZHhZFJb3RP
	 W6UXrLHs5LdRXCq7ZEZTQlMM3LWRUCq2uN8IIR6MHcvxeoZSDEq5fes/fMJkLI3UpOUVZ
	 Nz4B3QkNhM6s7HMH0xNebgh/od5+EQfTo1XMUiwHJkYwtU27Jbi+Ys/WvVxXsqgqDsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VcqcobY7;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8D96606A32D
	for <oe-kbuild-all@lists.linux.dev>; Fri, 18 Dec 2026 11:37:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8D96606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VcqcobY7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797593821; x=1829129821;
  h=date:from:to:cc:subject:message-id;
  bh=YUdraId2qNln6lsdaZcpxxqsRJqX9iZSm+6lNpK/BrE=;
  b=VcqcobY7v9PMpNlhs70/oeRgLb9QBy00jOHFTxo0KBCMbVuaCoPdIXQb
   HxZEVc5afetadHlBHw7ez8mVZzoozxADoqDfBOiQ+Vzo+OXTQwusunXaQ
   i7bunjVmG8sXzp1dpyvrHJH8L+KTnv8QtRNcwPCu7oup38DEA/CHRwNMN
   5itBwtkfHpS5jbLKZDMshC6NTqtHnLuOCBzQmVnGz2wufRq+JL2yqhDEJ
   01yzS/BkJ9QUQ5hRJJg3QOtcISFs2B0hJG9ffFG+uUpYKBbQqwoBWtp6f
   osAQh39EQqamZOVqpHdU6dgICnxNKB3u6LMHu5nQysOOGI6/5o7jf85Rh
   g==;
X-CSE-ConnectionGUID: Wz3amhVGQ4+s6S+5fX55KQ==
X-CSE-MsgGUID: OrFEiWbqQnCx6d/SgXI6Dw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6754528"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6754528"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 03:37:00 -0800
X-CSE-ConnectionGUID: e6z5pnz/Q6WLkDqzIz3OZg==
X-CSE-MsgGUID: jgX/b6ekTHWUg/7z6mbgmg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18111018"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 18 Dec 2026 03:36:59 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeWGe-000000004ab-2Ioh;
	Fri, 18 Dec 2026 11:36:56 +0000
Date: Fri, 18 Dec 2026 12:36:30 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android17-6.18 2/2]
 include/linux/ptshare.h:802:9: error: call to undeclared function
 'ptep_clear_flush_young'; ISO C99 and later do not support implicit function
 declarations
Message-ID: <20261218122836.I33Fusvp-lkp@intel.com>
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
head:   3dd93d5f1d922d5aa97103f2322c46b724c62e17
commit: de6870004b25744f2fa005206d5622b204a92e34 [2/2] ANDROID: PTSHARE: Flush client TLBs via rmap on reclaim and aging
config: arm-randconfig-2002-20261218 (https://download.01.org/0day-ci/archive/20261218/20261218122836.I33Fusvp-lkp@intel.com/config)
compiler: clang version 19.1.7 (https://github.com/llvm/llvm-project cd708029e0b2869e80abe31ddb175f7c35361f90)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218122836.I33Fusvp-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261218122836.I33Fusvp-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from fs/coredump.c:58:
   In file included from arch/arm/include/asm/tlb.h:25:
   In file included from include/asm-generic/tlb.h:15:
>> include/linux/ptshare.h:802:9: error: call to undeclared function 'ptep_clear_flush_young'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     802 |         return ptep_clear_flush_young_notify(vma, address, ptep);
         |                ^
   include/linux/mmu_notifier.h:662:39: note: expanded from macro 'ptep_clear_flush_young_notify'
     662 | #define ptep_clear_flush_young_notify ptep_clear_flush_young
         |                                       ^
   In file included from fs/coredump.c:58:
   In file included from arch/arm/include/asm/tlb.h:25:
   In file included from include/asm-generic/tlb.h:15:
>> include/linux/ptshare.h:808:9: error: call to undeclared function 'ptep_clear_flush'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     808 |         return ptep_clear_flush(vma, address, ptep);
         |                ^
   2 errors generated.
--
   In file included from fs/proc/nommu.c:24:
   In file included from arch/arm/include/asm/tlb.h:25:
   In file included from include/asm-generic/tlb.h:15:
>> include/linux/ptshare.h:802:9: error: call to undeclared function 'ptep_clear_flush_young'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     802 |         return ptep_clear_flush_young_notify(vma, address, ptep);
         |                ^
   include/linux/mmu_notifier.h:662:39: note: expanded from macro 'ptep_clear_flush_young_notify'
     662 | #define ptep_clear_flush_young_notify ptep_clear_flush_young
         |                                       ^
   In file included from fs/proc/nommu.c:24:
   In file included from arch/arm/include/asm/tlb.h:25:
   In file included from include/asm-generic/tlb.h:15:
>> include/linux/ptshare.h:808:9: error: call to undeclared function 'ptep_clear_flush'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     808 |         return ptep_clear_flush(vma, address, ptep);
         |                ^
   include/linux/ptshare.h:808:9: note: did you mean 'huge_ptep_clear_flush'?
   include/linux/hugetlb.h:1280:21: note: 'huge_ptep_clear_flush' declared here
    1280 | static inline pte_t huge_ptep_clear_flush(struct vm_area_struct *vma,
         |                     ^
   2 errors generated.


vim +/ptep_clear_flush_young +802 include/linux/ptshare.h

   797	
   798	static inline int
   799	ptshare_ptep_clear_flush_young_notify(struct vm_area_struct *vma,
   800					      unsigned long address, pte_t *ptep)
   801	{
 > 802		return ptep_clear_flush_young_notify(vma, address, ptep);
   803	}
   804	
   805	static inline pte_t ptshare_ptep_clear_flush(struct vm_area_struct *vma,
   806						     unsigned long address, pte_t *ptep)
   807	{
 > 808		return ptep_clear_flush(vma, address, ptep);
   809	}
   810	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
