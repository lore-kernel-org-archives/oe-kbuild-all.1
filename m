Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692685;
	b=h9kJ2TP3JtODoyyt8zHZkemyiEmrQRBBz+t8qzxka18IZwx7GLbIZFF6uCl7EsdeaRAB
	 rwWKV5+yyXxbfBfzPYTryRemJp9ZpuKzBNXv8qMj0/OQl+t3mgYwAqvJk+06tyUASlQy0
	 rpdiKQMv14qKrkqOn+wXHdjhUAE3qFvaAdCRxAi7mVwfqgWvAqBlVNFQTQOO21JHHjFvA
	 iejLiLdbw3K7knTLhXYx+jzvVnGFrmggJVa48jxySNGeslLmYGLYaXRgess/VoZskly4q
	 Xw/sqYdzvng/0r5cjQpdYmCwtfSHNNebjDUXqxf1McGrCrvyXuOHuU5CJPnZ8k4t7Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692685;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=zPWw7vyKKs44geU/F0JnL5YiY2KdAQxGm5Robgs7MiM=;
	b=YT2tjroolEvRoOuIK62p04CWXFBl/79O806ekOfNnVeFJcw+XH15a7FoKF7rbhcjDZmw
	 hmYjqcA/gy0YiVfnpkgVzrhznGdP3TpCY0aQ5cq293FrciHqHNXbJASkI5STsqL+bnYrR
	 agOSjkhWPZ1kDaR31Ml002hiNNSq8o34M1r2XHOXcXUdvbxBLe9TF+DXn2Qkbmk2CA6Gb
	 Jlp+q70WXuk2S55mJru75dUqf3gS//FWVNQtCygpKHuL6W807naXPSP1NLh/Jya4gIbJ3
	 zTQr72fnDgiWdEPyeB13j3jMSaki6ZS2McxQkQCrBhRIQT9k/FZIwg/JNJvPXmmVSEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JP3MdU1L;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3881606A338
	for <oe-kbuild-all@lists.linux.dev>; Tue,  8 Dec 2026 01:18:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3881606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JP3MdU1L
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796692685; x=1828228685;
  h=date:from:to:cc:subject:message-id;
  bh=zo71ofvSedxk++Xh0/Rd7HtYj7ifA8QovNBFNtr1A6I=;
  b=JP3MdU1LTdZfk4jkIQyURqwkOiF8unKu28PyPh8p5uvuzZqLGJxmDOcq
   QUjccymcow5Z5xqeqCvbSKdXXX5rTCjWmyT0c1OwVoaQ26h09PjH6v1vD
   wBVpmNz7cSfUEJzgqweKcezm90kLYipeB0Rl31zzwA1Rdz51r54KRC3ys
   0ShTJ98CC/cQNmeznaAA/YAnyLcPNnE14+LcLs/yCDTQt+PuT7SpRNlu6
   ehPu3FfazMxnZHDCMlaNjD2jKAQn60r4yRrNCV2RRXtFW7MiETaRlrcH7
   mp283wKfggpw9n2RoodfQ7tKO1EKXQY/MMO40D6ev0RmBfM4A6eP6wDZb
   Q==;
X-CSE-ConnectionGUID: 44HX90M1S9utrBmwqawWWg==
X-CSE-MsgGUID: 9Kfr+g1HQISUUkdsIyNg4w==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="56859"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="56859"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 17:18:04 -0800
X-CSE-ConnectionGUID: 7uiLACoFT5WymO+G/pcl7w==
X-CSE-MsgGUID: oapJbyvbQ0qEuXkeEGKkKw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14634131"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 07 Dec 2026 17:18:02 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xajqC-000000005is-2II7;
	Tue, 08 Dec 2026 01:18:00 +0000
Date: Tue, 08 Dec 2026 02:17:54 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android16-6.12-2026-03 1/1]
 kernel/sched/core.c:1361:21: warning: 'uclamp_mutex' defined but not used
Message-ID: <20261208021243.5sR7UTvw-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Sebastian,

FYI, the error/warning still remains.

tree:   https://android.googlesource.com/kernel/common android16-6.12-2026-03
head:   d7804e7b307e196def5ad93cdd34820a3c522e20
commit: d8fccd9ca5f905533dc6c26cfd1f91beb8691c95 [1/1] arm64: Allow to enable PREEMPT_RT.
config: arm64-randconfig-2006-20261207 (https://download.01.org/0day-ci/archive/20261208/20261208021243.5sR7UTvw-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 11.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261208/20261208021243.5sR7UTvw-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: d8fccd9ca5f9 ("arm64: Allow to enable PREEMPT_RT.")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261208021243.5sR7UTvw-lkp@intel.com/

All warnings (new ones prefixed by >>):

   In file included from include/linux/seqlock.h:19,
                    from include/linux/dcache.h:11,
                    from include/linux/fs.h:8,
                    from include/linux/highmem.h:5,
                    from kernel/sched/core.c:10:
>> kernel/sched/core.c:1361:21: warning: 'uclamp_mutex' defined but not used [-Wunused-variable]
    1361 | static DEFINE_MUTEX(uclamp_mutex);
         |                     ^~~~~~~~~~~~
   include/linux/mutex.h:101:22: note: in definition of macro 'DEFINE_MUTEX'
     101 |         struct mutex mutexname = __MUTEX_INITIALIZER(mutexname)
         |                      ^~~~~~~~~


vim +/uclamp_mutex +1361 kernel/sched/core.c

71f8bd4600521f kernel/sched.c      Ingo Molnar     2007-07-09  1349  
69842cba9ace84 kernel/sched/core.c Patrick Bellasi 2019-06-21  1350  #ifdef CONFIG_UCLAMP_TASK
2480c093130f64 kernel/sched/core.c Patrick Bellasi 2019-08-22  1351  /*
2480c093130f64 kernel/sched/core.c Patrick Bellasi 2019-08-22  1352   * Serializes updates of utilization clamp values
2480c093130f64 kernel/sched/core.c Patrick Bellasi 2019-08-22  1353   *
2480c093130f64 kernel/sched/core.c Patrick Bellasi 2019-08-22  1354   * The (slow-path) user-space triggers utilization clamp value updates which
2480c093130f64 kernel/sched/core.c Patrick Bellasi 2019-08-22  1355   * can require updates on (fast-path) scheduler's data structures used to
2480c093130f64 kernel/sched/core.c Patrick Bellasi 2019-08-22  1356   * support enqueue/dequeue operations.
2480c093130f64 kernel/sched/core.c Patrick Bellasi 2019-08-22  1357   * While the per-CPU rq lock protects fast-path update operations, user-space
2480c093130f64 kernel/sched/core.c Patrick Bellasi 2019-08-22  1358   * requests are serialized using a mutex to reduce the risk of conflicting
2480c093130f64 kernel/sched/core.c Patrick Bellasi 2019-08-22  1359   * updates or API abuses.
2480c093130f64 kernel/sched/core.c Patrick Bellasi 2019-08-22  1360   */
2480c093130f64 kernel/sched/core.c Patrick Bellasi 2019-08-22 @1361  static DEFINE_MUTEX(uclamp_mutex);
2480c093130f64 kernel/sched/core.c Patrick Bellasi 2019-08-22  1362  

:::::: The code at line 1361 was first introduced by commit
:::::: 2480c093130f64ac3a410504fa8b3db1fc4b87ce sched/uclamp: Extend CPU's cgroup controller

:::::: TO: Patrick Bellasi <patrick.bellasi@arm.com>
:::::: CC: Ingo Molnar <mingo@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
