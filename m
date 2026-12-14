Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281415;
	b=2+Yl3Rj9al+kA/JZvLokRMMVmtpJ2dldrZq1S+1AtNue7SyrENpNbdN58drV+U6oS2Wn
	 jgdznvxhyfLZiHdfHVm05BExSagQ18C4XdixzigRNUOqtvYKWJ/p/1OmJl/TElBWW3Lvt
	 l+dxHCOVYsXB3aRNbe6RkkpS+tvxJMMHy9I8Vv+FTYbTYhOkt5OyryMAvb9EJIFiFpJfk
	 0mp8mUsaJ/dN4snfEb/1Uc+irGaAKZd5LnYDlnO6tpVNqz/sWKdv3Q1ueo5dhc5ZASe+d
	 Xh2dIVZM/+0CVsI9jXC+ZaA9CFxTVfNOHJOFBR+s+87d23Gs9zwT7dV4AOft39h6oYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281415;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=pFjWB+Z2/TyaYP66aEGCCWU7mAwR4lyXTi7UYGoOznc=;
	b=MLcwpykMn5j50n5uzgaBfSj5/8/Z/uw50y4kniJje5d8uRJPzSIh/UT1r3bsVOyA7rLP
	 FI8uyOiDgSBHBLMl5ALjnOPQoy06R0YrdXm9xebgdSb037yxXrdWrdWawIDQOT3rJExDb
	 wVfgFHMXZzDPIS7ZZtDKzfGS0EAONII+AkhND0+uCR/O2A0uwKqZhMPASP4buLyRazprp
	 DhGDhsejdjeH9uc6wSiu//oRfVyURLyhTZv2vkhwBXbScbDgtq7pyENM7WNdQmSDvrEYW
	 Io1lYpQXciMj0y41wlBm8qgZa6qAbRB0FJwOAQL+bVc7sxV++KvSx1g43pZXlWxhnXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Fm3W3iDo;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5444606A32C
	for <oe-kbuild-all@lists.linux.dev>; Mon, 14 Dec 2026 20:50:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5444606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Fm3W3iDo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797281415; x=1828817415;
  h=date:from:to:cc:subject:message-id;
  bh=pFjWB+Z2/TyaYP66aEGCCWU7mAwR4lyXTi7UYGoOznc=;
  b=Fm3W3iDot4EUWvexwGdNxXFyaT/pqLctkkWGshb5DAOnX/IQJtXU1sZE
   kt9J92yr9i9Vsza9mOaacUwX+d8wNfA9EeA2grBDx6xdnev3u1UmNdaUK
   wx2dq8eyMA0O9zTBnfyBh+B6Qe93qjka8f5f1NJJ1kWyMbAW9ke67B0or
   3BJY9cGPqUoKEFIXJAbPpEbxM8axRgU1e5FjNv2RbHiZGTMhdW5poeyIs
   LHUW0FPS0xKVOzUkNRHRkQ2pKGgFQVs6jVkW0igQDGmIKDIJllLZ2q03Z
   Tn2FbPQQLAvSUPMnXigYlHTUEgU9Z4F9E20siBRj1HoznjAC64eBz8yoV
   g==;
X-CSE-ConnectionGUID: LUR01SsbRt2dQ95ri6HGzQ==
X-CSE-MsgGUID: vao3JvgWSPapVUcFXxFgPg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6195701"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6195701"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 12:50:14 -0800
X-CSE-ConnectionGUID: J7iyf8jSS0KR6XZg+pnG5Q==
X-CSE-MsgGUID: P+xB5yQhSE6EiBUmXq1mSg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="16538584"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 14 Dec 2026 12:50:13 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdCzp-000000002xN-1IG3;
	Mon, 14 Dec 2026 20:50:09 +0000
Date: Mon, 14 Dec 2026 21:49:11 +0100
From: kernel test robot <lkp@intel.com>
To: Christian Brauner <brauner@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev,
 Christian Brauner <christianvanbrauner@gmail.com>
Subject: [brauner-vfs:work.lockdep.nofault 9/10]
 lib/locking-selftest.c:2657:2: error: implicit declaration of function
 'lockdep_reset_lock'; did you mean 'lockdep_repin_lock'?
Message-ID: <20261214213921.pxINDfJe-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git work.lockdep.nofault
head:   0afa9c6b41c394eac84eb1211bf48fa8468d37c9
commit: dfec591cf830727b93acfba29317ee3d03ba4bc7 [9/10] lockdep/selftests: test the page fault wait type
config: nios2-randconfig-2200-20261214 (https://download.01.org/0day-ci/archive/20261214/20261214213921.pxINDfJe-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 8.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261214/20261214213921.pxINDfJe-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261214213921.pxINDfJe-lkp@intel.com/

All errors (new ones prefixed by >>):

   lib/locking-selftest.c: In function 'nofault_locks_init':
>> lib/locking-selftest.c:2657:2: error: implicit declaration of function 'lockdep_reset_lock'; did you mean 'lockdep_repin_lock'? [-Werror=implicit-function-declaration]
     lockdep_reset_lock(&nofault_mutex.dep_map);
     ^~~~~~~~~~~~~~~~~~
     lockdep_repin_lock
>> lib/locking-selftest.c:2657:35: error: 'struct mutex' has no member named 'dep_map'
     lockdep_reset_lock(&nofault_mutex.dep_map);
                                      ^
   lib/locking-selftest.c:2658:33: error: 'struct mutex' has no member named 'dep_map'
     lockdep_reset_lock(&plain_mutex.dep_map);
                                    ^
>> lib/locking-selftest.c:2659:33: error: 'struct rw_semaphore' has no member named 'dep_map'
     lockdep_reset_lock(&fault_rwsem.dep_map);
                                    ^
   cc1: some warnings being treated as errors


vim +2657 lib/locking-selftest.c

  2653	
  2654	static void nofault_locks_init(void)
  2655	{
  2656		/* Forget what earlier tests taught lockdep about these classes. */
> 2657		lockdep_reset_lock(&nofault_mutex.dep_map);
  2658		lockdep_reset_lock(&plain_mutex.dep_map);
> 2659		lockdep_reset_lock(&fault_rwsem.dep_map);
  2660	
  2661		mutex_init(&nofault_mutex);
  2662		lockdep_set_nofault(&nofault_mutex);
  2663		mutex_init(&plain_mutex);
  2664		init_rwsem(&fault_rwsem);
  2665		lockdep_set_wait_type(&fault_rwsem, LD_WAIT_FAULT);
  2666	}
  2667	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
