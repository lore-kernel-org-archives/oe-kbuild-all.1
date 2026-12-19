Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797702336;
	b=YbhkKIeGS2PO7Grt6Gd1Zhk3Es4rdSNcbZTMx/BMWenD47txQo+cBgjGjAMyXLUlL330
	 2XD55EWE1kelQvpvl/3eP0Iv+g9LiZWPLTmacA4vKhDdR/v6Q0SWuCuS1pOpHicU1CMye
	 zsZvWcbeoglMi1Qvtm8xyF+81VyOJpcxdHbzSNmmzDzhUGFAXAfJH/uwcLALbFMsMSn6g
	 y0TuUI4aOikSck+8Zo1WtHhJ0xZSiuI7bNj727w0xNp0pKhE4hJYU05el8MZKcN9885fj
	 utoR01/0Ft6Tv+QIIc+EihCyFFraIi7rM6amQchakprVwqy2+xVDG74nSk+FgF33mDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797702336;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=MSvOglbuyzS5nUkT+1y/bLvRAlThzc976mwpxalxhR8=;
	b=m7WjVHoE5tEO/Gb0K7VCmlIvoCPuMEB3hq2o+jKNBeL3EEvOeINSqBxhd2hsjudzbOGf
	 HygKMYHcxiHszg6wEcfzxieebEu/Jd/Q5GN2xpr15Yv1H69NTZ9uy9x/7a2duK1zVkGMe
	 GC851EdkOCydN3LQMSxmqNd20fBfFREXS7yyMHVEs1ufrs/LnFUUHSrGVhNqTydg2TKT0
	 yUh8I0pWNFD/B4IjZMTfYPx93g3+whlPUBnt835CxOoHDWCfd5pvSQvE0Ir8Cpd4jc88W
	 WJ2GiMBLKVexf1eE/fuOdNe/zSeGvEE3j/wxNG5iY39VJt0vM8qstNe6BT+f/BKSuyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=O4cMt94r;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36EAF606A32F
	for <oe-kbuild-all@lists.linux.dev>; Sat, 19 Dec 2026 17:45:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36EAF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=O4cMt94r
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797702335; x=1829238335;
  h=date:from:to:cc:subject:message-id;
  bh=MSvOglbuyzS5nUkT+1y/bLvRAlThzc976mwpxalxhR8=;
  b=O4cMt94rvp4STmlXmpQF10XZ4COsoSBXcb7AznWSuyJ+Hc8udFSl7jH5
   PBwjOaBtLPqh6Ez2OneUTJu7OpV5X+y/jyiHe+UMfcNrFCthwjk99DpP/
   DQ3YSHSulwbPUPb+D1wF7BHEvpD0vaQLfLaBs9qchl9A69zXpyDjJNL3o
   u5xIgs62jCCjsQgHdw/1iEA8AO/8KOsMRKXxMiKFC/SavkdjHWyWmJJ/l
   QQ9uxqZheoVpiE6x1E5qVfrwd3ZvPkMqIhoURFsOfU0tJsjqNZXELktJz
   /YnOqSS17BvEY1ULN8Fb60sQdTKPlkAAnzS3RNMYXPm0yLPprmeyLoEDW
   w==;
X-CSE-ConnectionGUID: ltdYK2JVSlO20tDnQHc0Pw==
X-CSE-MsgGUID: 90ERrgcATsu+/2kTKsNrxA==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6867020"
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="6867020"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 09:45:34 -0800
X-CSE-ConnectionGUID: joB27FxKRZaKhNNnPXZvmA==
X-CSE-MsgGUID: 76/eS/feSFGdRt29Dj7oNw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="18216413"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 19 Dec 2026 09:45:34 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeyUt-00000000513-10Nu;
	Sat, 19 Dec 2026 17:45:31 +0000
Date: Sat, 19 Dec 2026 18:44:58 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android15-6.6 1/1]
 include/trace/hooks/swapfile.h:16:1: sparse: sparse: incorrect type in
 assignment (different address spaces)
Message-ID: <20261219184412.paTHWfNR-lkp@intel.com>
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
head:   f2f2b781cc4e4e4ab9720dc08a083a9380b4b483
commit: ccb1d3419608426e9c33535aa6c8db2646919e5d [1/1] ANDROID: vendor hooks: add hooks to support the functionality and management of multiple swap devices.
config: i386-randconfig-r2308-20261219 (https://download.01.org/0day-ci/archive/20261219/20261219184412.paTHWfNR-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261219/20261219184412.paTHWfNR-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261219184412.paTHWfNR-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   mm/swapfile.c:459:9: sparse: sparse: context imbalance in '__try_to_reclaim_swap' - different lock contexts for basic block
   mm/swapfile.c: note: in included file (through include/linux/wait.h, include/linux/wait_bit.h, include/linux/fs.h, include/linux/highmem.h, ...):
   include/linux/list.h:229:25: sparse: sparse: context imbalance in 'swap_do_scheduled_discard' - unexpected unlock
   mm/swapfile.c:629:13: sparse: sparse: context imbalance in 'cluster_reclaim_range' - unexpected unlock
   mm/swapfile.c:766:23: sparse: sparse: context imbalance in 'alloc_swap_scan_cluster' - different lock contexts for basic block
   mm/swapfile.c:785:31: sparse: sparse: context imbalance in 'swap_reclaim_full_clusters' - unexpected unlock
   mm/swapfile.c:1052:13: sparse: sparse: context imbalance in 'swap_offset_available_and_locked' - wrong count at exit
   mm/swapfile.c:1190:28: sparse: sparse: context imbalance in 'scan_swap_map_slots' - unexpected unlock
   mm/swapfile.c: note: in included file:
>> include/trace/hooks/swapfile.h:16:1: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct tracepoint_func *it_func_ptr @@     got struct tracepoint_func [noderef] __rcu *funcs @@
   include/trace/hooks/swapfile.h:16:1: sparse:     expected struct tracepoint_func *it_func_ptr
   include/trace/hooks/swapfile.h:16:1: sparse:     got struct tracepoint_func [noderef] __rcu *funcs
   mm/swapfile.c:1415:36: sparse: sparse: context imbalance in 'swap_info_get_cont' - unexpected unlock
   mm/swapfile.c:459:9: sparse: sparse: context imbalance in '__swap_entry_free' - different lock contexts for basic block
   mm/swapfile.c:459:9: sparse: sparse: context imbalance in '__swap_entries_free' - different lock contexts for basic block
   mm/swapfile.c:1620:23: sparse: sparse: context imbalance in 'swap_entry_range_free' - different lock contexts for basic block
   mm/swapfile.c:459:9: sparse: sparse: context imbalance in 'cluster_swap_free_nr' - different lock contexts for basic block
   mm/swapfile.c:1700:38: sparse: sparse: context imbalance in 'put_swap_folio' - different lock contexts for basic block
   mm/swapfile.c:1744:28: sparse: sparse: context imbalance in 'swapcache_free_entries' - unexpected unlock
   mm/swapfile.c:459:9: sparse: sparse: context imbalance in 'swap_swapcount' - different lock contexts for basic block
   mm/swapfile.c:459:9: sparse: sparse: context imbalance in 'swp_swapcount' - different lock contexts for basic block
   mm/swapfile.c:459:9: sparse: sparse: context imbalance in 'swap_page_trans_huge_swapped' - different lock contexts for basic block
   mm/swapfile.c: note: in included file (through include/linux/rculist.h, include/linux/dcache.h, include/linux/fs.h, include/linux/highmem.h, ...):
   include/linux/rcupdate.h:817:9: sparse: sparse: context imbalance in 'unuse_pte' - unexpected unlock
   include/linux/rcupdate.h:817:9: sparse: sparse: context imbalance in 'unuse_pte_range' - unexpected unlock
   mm/swapfile.c:459:9: sparse: sparse: context imbalance in '__swap_duplicate' - different lock contexts for basic block
   mm/swapfile.c:3975:23: sparse: sparse: context imbalance in 'add_swap_count_continuation' - different lock contexts for basic block

vim +16 include/trace/hooks/swapfile.h

    12	
    13	DECLARE_HOOK(android_vh_get_swap_pages_bypass,
    14		TP_PROTO(struct swap_info_struct *si, int entry_order, bool *skip),
    15		TP_ARGS(si, entry_order, skip));
  > 16	DECLARE_RESTRICTED_HOOK(android_rvh_get_swap_pages_bypass,
    17		TP_PROTO(struct swap_info_struct *si, int entry_order, bool *skip, swp_entry_t *entry),
    18		TP_ARGS(si, entry_order, skip, entry), 3);
    19	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
