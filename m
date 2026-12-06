Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556660;
	b=5BzQ7Gqpg7Ze+SxJZLcKot70WFCQz6a5v1vhuC7rLaPjWgjJZ8uIPZiLHsgDna9Kwipw
	 bcpC25vrMK8G/gW+55j+Iv8go9SGlbRO6eMAy3VH33LOa81s8AyKprz1A2OQNzd3BRv5T
	 YkWrzY7fGXemAENOhhbHtWWpIndTZfEOfnT/yqod/aKHfYmigguZEy2UrhU4rNftFXHas
	 FZVhqTv8KE5fqO8sH7JeB3Ofe45RiWpB220Y5Nq0mNeP3S74mAiuxsKyoRW2CX3u1VkxW
	 rWvnvfbYygCD/U2mgftVMEsI/Yu8K9r/VrBNGMUTqkms69gEmKkL/gKW/iCBO6dXIrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556660;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ERTKPLW7diMyzdiJw2qRVMz85rEGtPgrQ+izIYaegBE=;
	b=G7IQIfSn2aVWRUzYm3zkVCxfM70LNCyHXkskFZYZRnkHO2feHmLhgLHr1T2tdefnWepC
	 wr6WhuHpGzx+bdc0oD8hsQ5WcXGlNSdsu1ULzgNfheU1n6mJEB2fOD8t2n88UF2eUAbad
	 AGC/X+viXMujY+fCK2ItFcfmTWNyhL80rLiIglzSbJLsUdR1NCBmms594YZQQyfmt+Dvs
	 xx8bIwFEsP9/XiSVPCucHgH4+D2iBqJCHBeXbKAjLDAjp+5pPbMLkBPL68Nl6hHh1KvGa
	 xCsrKTiC1CxQj0Wbus7K77MTBJ1Qjtm2AcVxmnk31SLEcjXL1TrIAZfoceesF3RHT4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ph3T06ds;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E36B606A326
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 11:31:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E36B606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ph3T06ds
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556661; x=1828092661;
  h=date:from:to:cc:subject:message-id;
  bh=ERTKPLW7diMyzdiJw2qRVMz85rEGtPgrQ+izIYaegBE=;
  b=Ph3T06dsGYZefYW9o8ePLAYk1yNX+ODSlXS9VsL80jOnrZcLYvqDeMU3
   YMGQviarElgCZCgcrd9NzlE+LZe902xzQV8PiIaimfp0NyBYHXfH/CDBN
   iSiiAvwN4Y/PX+7KiStEAj87DjGzPu5izpjUrB48hQJc5FlwPtPZfEExq
   bo0WIaHSgPgnurxSQWntOU1bKJZM/94DtiAvhtzuTpKe754LJq9fFRXZi
   8fLllE1BF/ijc084CAYCnmnrHANqORGyLeMKYjdPRF6K+nv4CbQovNw7B
   YamMH36s0A++TSmasFQFfoobSZ121HRx64UyHxoRxdY9sZhc/ydp0IVHF
   w==;
X-CSE-ConnectionGUID: 5mT3dzpgTqiIvuwumYQSug==
X-CSE-MsgGUID: w5KsWF6JTt+Dj27HI0kZHg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5485863"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5485863"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:31:00 -0800
X-CSE-ConnectionGUID: vCJl5M+tRS6qpz3wOsjvIA==
X-CSE-MsgGUID: 6V717rmwS4ClrumeGdY/6Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="16455700"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 06 Dec 2026 03:30:59 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaASF-0000000051A-3xqq;
	Sun, 06 Dec 2026 11:30:55 +0000
Date: Sun, 06 Dec 2026 12:29:55 +0100
From: kernel test robot <lkp@intel.com>
To: SJ Park <sj@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [sj:damon/next 115/122] mm/damon/paddr.c:424:3: warning:
 variable 'applied' is uninitialized when used here
Message-ID: <20261206101720.oJArUdtx-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/sj/linux.git damon/next
head:   2c3434c082e44500925916cca03e0abd978bae77
commit: 1707d6b8e0c6f68339bad90ddecbda9c9fa0e77e [115/122] mm/damon/paddr: use damos_pa_walk_folio() in damon_pa_de_activate()
config: sparc64-randconfig-2200-20261206 (https://download.01.org/0day-ci/archive/20261206/20261206101720.oJArUdtx-lkp@intel.com/config)
compiler: clang version 20.1.8 (https://github.com/llvm/llvm-project 87f0227cb60147a26a1eeb4fb06e3b505e9c7261)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261206/20261206101720.oJArUdtx-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261206101720.oJArUdtx-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> mm/damon/paddr.c:424:3: warning: variable 'applied' is uninitialized when used here [-Wuninitialized]
     424 |         *applied += folio_nr_pages(folio);
         |          ^~~~~~~
   mm/damon/paddr.c:410:22: note: initialize the variable 'applied' to silence this warning
     410 |         phys_addr_t *applied;
         |                             ^
         |                              = NULL
   1 warning generated.


vim +/applied +424 mm/damon/paddr.c

   404	
   405	static struct folio * damos_pa_de_activate_walk_fn(phys_addr_t addr,
   406			unsigned long addr_unit, struct damos *s,
   407			unsigned long *sz_filter_passed, void *arg)
   408	{
   409		struct folio *folio;
   410		phys_addr_t *applied;
   411	
   412		folio = damon_get_folio(PHYS_PFN(addr));
   413		if (damon_pa_invalid_damos_folio(folio, s))
   414			return NULL;
   415		if (damos_pa_filter_out(s, folio))
   416			return folio;
   417		else
   418			*sz_filter_passed += folio_size(folio) / addr_unit;
   419	
   420		if (s->action == DAMOS_LRU_PRIO)
   421			folio_activate(folio);
   422		else
   423			folio_deactivate(folio);
 > 424		*applied += folio_nr_pages(folio);
   425		return folio;
   426	}
   427	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
