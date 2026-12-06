Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556477;
	b=i76EctEc7mR60Ze+oyzZLnfG18kRyLztpQOiWFySAE/2lx8OuFD9Zj2OhZ97534jLFwg
	 abbBi8HM3TS8TDWl6kY/VLzjm4d5ZhrGwbPH3sMOD/kQcLY3jZcWFw/5BaQY0HWmDIk6l
	 /x35X31qVKjFzX1HvxHiblbE0RhTk8Si4QpObIAwTobC9+o5zH0fbNn0gmrTI/6EfelLi
	 9bbE+rRcwuNJq2of+XpcjLS4n8G7fTTArvxnt7EiTD/3HteJzrkT989ltOp82PXmbzsdp
	 sujQlhZYwx5NHsFYw7gci/HTbOgbPpn2NSSua2weGh7fCatIx5EVwDRjqBVxmv4NM6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556477;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=X95St/YGROQek5qjkppvTiHmpk2PjycNd9OFZwFGh98=;
	b=N4oJ0pnp1GopP0sc4fl3ztL/HprcbFfVNH0eVvhCpgHy6U+0y7OzNwh3lIY5mUGbyIUv
	 nNcMA4C0pU07tKMBYvqSCfne6Warqcg36Jr2KwsLFWUymKwGPD+Hf0uvX6Jwcm69rrC/T
	 jAy1ELHunvKkeSTwzfW2KDxhqSo0AluL6vnXcz4jyYLjbGNNcVctRZydeIA/CSc9OFgH0
	 fd02om86b9wUdrmjC5zAGONjMxL6z8h0d+U/L07/OiZ+Aw4nYmM3mFVEdRQ0I/xtQZf/x
	 RpJGTi9l5L9o23+it+1uvSp9xrkILzi2eR16DgoR7JyIQNDmySf45PG/O/bD2rHuK4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hAp+ymz8;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF485606A68E
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 11:27:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF485606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hAp+ymz8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556477; x=1828092477;
  h=date:from:to:cc:subject:message-id;
  bh=X95St/YGROQek5qjkppvTiHmpk2PjycNd9OFZwFGh98=;
  b=hAp+ymz8UADoBtJa9zATGvHPU/q5ySXHMLR1UM2EQ1RfMlwXQztQxZOD
   C63ZNZwRiqOTooDvFct+dFXiZJ43PlufBu0JRs6RiP9tzabt+8tQ+DjIf
   +mkRgVMV+BUiKOkw1T8HSg1lrYzK/WQvramLRz2IfQadbJnuQ6LTeF0GS
   UBPLTRDejaLR+WE/nh88QDb3VbW/3hCPkdPZ7Hoi3SInL777PvdRcCd9V
   xXS2JE3EMgsxsbiNcwCT/9k0+U14hYScDEhXO53zJfHf6V+jwsG44vJc2
   zuh1exI8gBUNBhMVzydOS2yFnqYrH7jFDFSsOXF5KiVVw/DjFyikdp+hn
   Q==;
X-CSE-ConnectionGUID: IMr5LQRERuOh7HTJV4U4Tg==
X-CSE-MsgGUID: gQS0LI/dQHiAEE1fCK6hRA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5384245"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5384245"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:27:54 -0800
X-CSE-ConnectionGUID: ozIr/Q4DTuilrRv/o0aWSA==
X-CSE-MsgGUID: O8ACvWfnSbSxOfYTBwi5Vw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14498750"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 06 Dec 2026 03:27:52 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAPG-000000004sr-1ECl;
	Sun, 06 Dec 2026 11:27:50 +0000
Date: Sun, 06 Dec 2026 12:27:29 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android17-6.18 0/1] mm/page_alloc.c:220:1:
 sparse: sparse: symbol 'restrict_cma_redirect' was not declared. Should it be
 static?
Message-ID: <20261204121159.FNKUahDE-lkp@intel.com>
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
head:   5956063c81a5fd8b28763ca89787c549cfb05db3
commit: 5ee98c79a85fdf4b848a6ab0eaa9f49f3e117c1b [0/1] ANDROID: cma: redirect page allocation to CMA
config: x86_64-randconfig-2300-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204121159.FNKUahDE-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204121159.FNKUahDE-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204121159.FNKUahDE-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> mm/page_alloc.c:220:1: sparse: sparse: symbol 'restrict_cma_redirect' was not declared. Should it be static?
   mm/page_alloc.c:1681:25: sparse: sparse: incorrect type in argument 3 (different base types) @@     expected restricted int flags @@     got restricted fpi_t [usertype] fpi_flags @@
   mm/page_alloc.c:1681:25: sparse:     expected restricted int flags
   mm/page_alloc.c:1681:25: sparse:     got restricted fpi_t [usertype] fpi_flags
   mm/page_alloc.c:1689:25: sparse: sparse: incorrect type in argument 3 (different base types) @@     expected restricted int flags @@     got restricted fpi_t [usertype] fpi_flags @@
   mm/page_alloc.c:1689:25: sparse:     expected restricted int flags
   mm/page_alloc.c:1689:25: sparse:     got restricted fpi_t [usertype] fpi_flags
   mm/page_alloc.c:1052:31: sparse: sparse: cast from restricted fpi_t
   mm/page_alloc.c:1052:31: sparse: sparse: cast from restricted fpi_t
   mm/page_alloc.c:3048:13: sparse: sparse: context imbalance in '__free_frozen_pages' - different lock contexts for basic block
   mm/page_alloc.c:3170:33: sparse: sparse: context imbalance in 'free_unref_folios' - unexpected unlock
   mm/page_alloc.c:1052:31: sparse: sparse: cast from restricted fpi_t
   mm/page_alloc.c:3493:20: sparse: sparse: context imbalance in 'rmqueue_pcplist' - different lock contexts for basic block
   mm/page_alloc.c:5423:9: sparse: sparse: context imbalance in 'alloc_pages_bulk_noprof' - different lock contexts for basic block
   mm/page_alloc.c:1052:31: sparse: sparse: cast from restricted fpi_t

vim +/restrict_cma_redirect +220 mm/page_alloc.c

   209	
   210	/*
   211	 * By default, when restrict_cma_redirect is false, all movable allocations
   212	 * are eligible for redirection to CMA region (i.e movable allocations are
   213	 * not restricted from CMA region), when there is sufficient space there.
   214	 * (see __rmqueue()).
   215	 *
   216	 * If restrict_cma_redirect is set to true, only MOVABLE allocations marked
   217	 * __GFP_CMA are eligible to be redirected to CMA region. These allocations
   218	 * are redirected if *any* free space is available in the CMA region.
   219	 */
 > 220	DEFINE_STATIC_KEY_FALSE(restrict_cma_redirect);
   221	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
