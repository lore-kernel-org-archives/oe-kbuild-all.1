Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796285094;
	b=kiiCn+S70ogWataWWRRp519almhaLCvPzfHnV77E6RZGrpxVSo1/5TOyutL117FuWdp4
	 z9JSjcuSy/stTgi6/RDSgIYxN2cCat6W9hbGYoVg+tQCWFKKUeVJyMLgGlYRwTxlgyERb
	 L7FgDWwxaOFdmPMkufp4TTg1IorqFCyg03afXrqbmVW43+MpSPoLTH63HyrXLd3EMWoVt
	 ekRcUfdjtNMWR3RQBG2oaxsyBVTMksloYq78piogAXFWgTXgXpvA2EphE8uCkn9yH6xZC
	 IDcCeEFUbH3L3RWRaZWKK+y87af0mI87a2YFB69Ee4g3cFJ1yzt6ZGiGI36vRe3YdJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285094;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=NBzEx98HX1kUp1rYFj7WO2g2/vwZv3TLdrFE04Fm5jI=;
	b=N50+gi8oTWCWanbQV2tqX5Jx9BvnCXXB2GHN9JwCzUa/MIGm8VyZZz0qnIT25tPYkRA+
	 30YsCYvq1j9mda2Q95FiCOlIcBkxYHgDRdL0jRl/cZydFGJb+oPJL0awuby0MtbGSVWlo
	 pCfYLtiFaTrzTF4MupVsZDVK738uQ8dZhHI33omzO8AhIiM3nMgu4LYj7C/DXlTpXgaH4
	 kdDy6JjMTwryoDd9pYCRC6r/AeSBi/72EzC/mZSCn+oFRNxZDEc8tYUEMF2EgU9BDOcVt
	 td1hp7JKDKw2n+ChjM11P2StAjIHUj6yriFrFSoWOU0+lzPmoFeXqdAjKZcfEgKicdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="DBi9L6/D";
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4C23606A32D
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 08:04:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4C23606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DBi9L6/D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796285094; x=1827821094;
  h=date:from:to:cc:subject:message-id;
  bh=NBzEx98HX1kUp1rYFj7WO2g2/vwZv3TLdrFE04Fm5jI=;
  b=DBi9L6/DTX62wCiHb1Y8cRidJPwvgD+jZSN80JY7zjyO2Woz8MaaVWTA
   8R/TnGdYwQLMzvX8VZw7JbDwdlexZ1wwqDwgA0NvVKe5Cudt851mDkgCi
   eCMajZIcGaoDSHKLeYiinZW4CfF/LbRpO24R1vtwr5Zs1i8vZ7AmC1+9R
   to1g2/AlUKoMt2t1tqztCp/GPY3QgnxDvTbYAOMyV5ii1Kh80Hg80x3t2
   bWhBlL1tc/Fe170Rey9Gg+t4qNCv/DFgJ5gDPYxTdfLeFZTx1Eb58QzEJ
   0kyAuSpwXwDP49XlJyuRUDfOYx+KssQMPpN/Fkr9tQCDiMRL9HrNgGjPY
   g==;
X-CSE-ConnectionGUID: UIN9d4oFT1m+E7tCtoTDkw==
X-CSE-MsgGUID: qhMpq4GiQcWY9icx0LkxQQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5120919"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5120919"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 00:04:54 -0800
X-CSE-ConnectionGUID: B9KY449NT26l1u7Sll78PQ==
X-CSE-MsgGUID: ZzANWcEjQ0mSLJBbLd53sQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="14307744"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 03 Dec 2026 00:04:52 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ1o9-000000003d2-3czk;
	Thu, 03 Dec 2026 08:04:49 +0000
Date: Thu, 03 Dec 2026 09:04:30 +0100
From: kernel test robot <lkp@intel.com>
To: Marco Elver <elver@google.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Peter Zijlstra <peterz@infradead.org>
Subject: lib/test_context-analysis.c:470:17: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261203085455.zwCr6oYf-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: d3febf16dee28a74b01ba43195ee4965edb6208f locking/local_lock: Support Clang's context analysis
date:   11 months ago
config: x86_64-randconfig-r2306-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203085455.zwCr6oYf-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203085455.zwCr6oYf-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: d3febf16dee2 ("locking/local_lock: Support Clang's context analysis")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203085455.zwCr6oYf-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   lib/test_context-analysis.c:148:1: sparse: sparse: undefined identifier '__cond_acquire'
   lib/test_context-analysis.c:83:1: sparse: sparse: context imbalance in 'test_raw_spinlock_trylock' - wrong count at exit
   lib/test_context-analysis.c:83:1: sparse: sparse: context imbalance in 'test_raw_spinlock_guard' - wrong count at exit
   lib/test_context-analysis.c:90:20: sparse: sparse: context imbalance in 'test_raw_spinlock_trylock_extra' - wrong count at exit
   lib/test_context-analysis.c:107:1: sparse: sparse: context imbalance in 'test_spinlock_trylock' - wrong count at exit
   lib/test_context-analysis.c:107:1: sparse: sparse: context imbalance in 'test_spinlock_guard' - wrong count at exit
   lib/test_context-analysis.c:114:20: sparse: sparse: context imbalance in 'test_spinlock_trylock_extra' - wrong count at exit
   lib/test_context-analysis.c:131:1: sparse: sparse: context imbalance in 'test_write_lock_guard' - wrong count at exit
   lib/test_context-analysis.c:148:1: sparse: sparse: context imbalance in 'test_read_lock_guard' - wrong count at exit
   lib/test_context-analysis.c:191:9: sparse: sparse: context imbalance in 'test_mutex_trylock' - wrong count at exit
   lib/test_context-analysis.c:203:20: sparse: sparse: context imbalance in 'test_mutex_guard' - wrong count at exit
   lib/test_context-analysis.c:209:20: sparse: sparse: context imbalance in 'test_mutex_cond_guard' - wrong count at exit
   lib/test_context-analysis.c: note: in included file:
   include/linux/seqlock.h:1255:28: sparse: sparse: context imbalance in 'test_seqlock_scoped' - unexpected unlock
   lib/test_context-analysis.c:315:20: sparse: sparse: context imbalance in 'test_rwsem_guard' - wrong count at exit
   lib/test_context-analysis.c:321:20: sparse: sparse: context imbalance in 'test_rwsem_cond_guard' - wrong count at exit
   lib/test_context-analysis.c: note: in included file:
   include/linux/rcupdate.h:908:9: sparse: sparse: context imbalance in 'test_rcu_guard' - unexpected unlock
   lib/test_context-analysis.c:457:20: sparse: sparse: context imbalance in 'test_srcu_guard' - wrong count at exit
>> lib/test_context-analysis.c:470:17: sparse: sparse: Initializer entry defined twice
   lib/test_context-analysis.c:470:17: sparse:   also defined here
   lib/test_context-analysis.c:500:20: sparse: sparse: context imbalance in 'test_local_lock_guard' - wrong count at exit
   lib/test_context-analysis.c:514:17: sparse: sparse: Initializer entry defined twice
   lib/test_context-analysis.c:514:17: sparse:   also defined here
   lib/test_context-analysis.c:530:17: sparse: sparse: context imbalance in 'test_local_trylock' - unexpected unlock

vim +470 lib/test_context-analysis.c

   468	
   469	static DEFINE_PER_CPU(struct test_local_lock_data, test_local_lock_data) = {
 > 470		.lock = INIT_LOCAL_LOCK(lock),
   471	};
   472	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
