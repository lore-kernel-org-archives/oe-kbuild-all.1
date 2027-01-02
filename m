Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798877889;
	b=i0DYxK5+Xe6csCaGGiaaYMTk0HH9VoOPWrKeVhLMqz/UCHHHxyzSqGJvB481Sz9mokD6
	 dKqdGtGeVSOz+286hHef6Y64i7wVJrzv8VXomu5EXsIAH9lZIrMGhIzieEfyx8BO9FZnn
	 ld8z7y5mS4W4C1XGG6yq6z6aHFBGethcHCozXA9W8C9Bl+cRpK1ZYEzChn5c1g0LmXC9o
	 ygWkgPkj8Kxwf9OF6EAvBGDgmvCV3pnqTjQ0lK+hzuOjKSKyRWMKWnLkVyhA+ZfWepAJP
	 wkzX4fm/A+08YZIJ2166iXvWGYfZiTnSBNx4pdYRX7ygB/NpzRcDLjSUmhECJ8Kc8/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798877889;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=5kBySIp0msx2RD7Rx9AIYICL2BNAj88ix8/2jwX9SLM=;
	b=NJyBoUsxBSekOuT04zU0bRVWMv/Sbj4asReDk/fLgOwpSjs01jYXUmjoRSurY0Y6selB
	 xs8KBQC6ZVkxO12SypLegzV6ITgi47R1bMur1X1XXAblyffWVR7NQ9ey7yOG8O9VnSjFq
	 5c/SjRV5ahghVyc8CXh97Vcpa1oBzX23JsGPHsi7xrUsGy11oOcMEA79xnObRrEzib5li
	 iB0H7SJxnLTC2WE9wu08SPLd+CgPOh/999C67VYYMFMv3kxIlMhv/XOQFhzKLGjz74k4c
	 IJvySVp6QdENromeG2Df3sCIhCkY72MpPBSvP9cHwnmDouAA/6jV9VTHiBNSgx1UWsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CDtmi+Re;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50D60606A31F
	for <oe-kbuild-all@lists.linux.dev>; Sat,  2 Jan 2027 08:18:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50D60606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CDtmi+Re
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798877890; x=1830413890;
  h=date:from:to:cc:subject:message-id;
  bh=5kBySIp0msx2RD7Rx9AIYICL2BNAj88ix8/2jwX9SLM=;
  b=CDtmi+ReT2WsIpzJN3X+W3l1jzIC3HEA+sloPmEgmmnc7ejwuSDKBd8T
   DaHqP6kh4yX7bJr/kkCXVd3cTeQf1BkzlV1n1FNgTxPtyQqCf8mk8Vugn
   rQHxJ8z5ObS9BTB5KOz+GXv06+qy/taJWWvqVMDftSP8yU0Ltnh0uVcvx
   V8WQO9uXbMUzN4gGn29QgQzORpA+DFuL4+vMyzZ06xzjS5y2LwZh9feUM
   HXnpeo7fsFNCpQ/cI9uyA2JbFT/yKAOs4W3Mv4P3qvYqOAjBIKfrsLDm8
   SpRJ9yxs7YTPzbnOWZhp2fZdJYQoc/DO8m/oHkJAt7L+wG24mZLN11Bf3
   w==;
X-CSE-ConnectionGUID: tyFI2OfyS8GQUG+1uBjNTw==
X-CSE-MsgGUID: PXxpo551SAi84MUIOTZIDA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7577734"
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="7577734"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Jan 2027 00:18:08 -0800
X-CSE-ConnectionGUID: 0xdOCb1FRb2kEfc1tqTdTg==
X-CSE-MsgGUID: Po6qzg/hSs+vggMHyHQbhA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="20932486"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 02 Jan 2027 00:18:07 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjuJQ-000000001CH-0GXF;
	Sat, 02 Jan 2027 08:18:04 +0000
Date: Sat, 02 Jan 2027 09:17:19 +0100
From: kernel test robot <lkp@intel.com>
To: Bart Van Assche <bvanassche@acm.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [bvanassche:thread-safety 10/612]
 kernel/time/posix-cpu-timers.c:685:9: sparse: sparse: incorrect type in
 argument 1 (different address spaces)
Message-ID: <20270102091017.R1v4qhL8-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/bvanassche/linux thread-safety
head:   35e14830d90c56a0763055cff0ffd7b081c403ab
commit: 5dd80f083ee37a6f7df37ceb9a13625adcf0219c [10/612] compiler-context-analysis: Define __CONTEXT_ANALYSIS_ENABLED
config: um-randconfig-r2309-20270102 (https://download.01.org/0day-ci/archive/20270102/20270102091017.R1v4qhL8-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
sparse: v0.6.5-rc1-508-g28d5bf99
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270102/20270102091017.R1v4qhL8-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270102091017.R1v4qhL8-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> kernel/time/posix-cpu-timers.c:685:9: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct spinlock [usertype] *l @@     got struct spinlock [noderef] __rcu * @@
   kernel/time/posix-cpu-timers.c:685:9: sparse:     expected struct spinlock [usertype] *l
   kernel/time/posix-cpu-timers.c:685:9: sparse:     got struct spinlock [noderef] __rcu *
>> kernel/time/posix-cpu-timers.c:696:9: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct spinlock [usertype] *l @@     got struct spinlock [noderef] __rcu * @@
   kernel/time/posix-cpu-timers.c:696:9: sparse:     expected struct spinlock [usertype] *l
   kernel/time/posix-cpu-timers.c:696:9: sparse:     got struct spinlock [noderef] __rcu *
   kernel/time/posix-cpu-timers.c:731:9: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct lockdep_map const *lock @@     got struct lockdep_map [noderef] __rcu * @@
   kernel/time/posix-cpu-timers.c:731:9: sparse:     expected struct lockdep_map const *lock
   kernel/time/posix-cpu-timers.c:731:9: sparse:     got struct lockdep_map [noderef] __rcu *
   kernel/time/posix-cpu-timers.c:1455:9: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct spinlock [usertype] *lock @@     got struct spinlock [noderef] __rcu * @@
   kernel/time/posix-cpu-timers.c:1455:9: sparse:     expected struct spinlock [usertype] *lock
   kernel/time/posix-cpu-timers.c:1455:9: sparse:     got struct spinlock [noderef] __rcu *
   kernel/time/posix-cpu-timers.c:1515:36: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct spinlock [usertype] *lock @@     got struct spinlock [noderef] __rcu * @@
   kernel/time/posix-cpu-timers.c:1515:36: sparse:     expected struct spinlock [usertype] *lock
   kernel/time/posix-cpu-timers.c:1515:36: sparse:     got struct spinlock [noderef] __rcu *
   kernel/time/posix-cpu-timers.c: note: in included file:
   include/linux/sched/signal.h:793:37: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct spinlock [usertype] *lock @@     got struct spinlock [noderef] __rcu * @@
   include/linux/sched/signal.h:793:37: sparse:     expected struct spinlock [usertype] *lock
   include/linux/sched/signal.h:793:37: sparse:     got struct spinlock [noderef] __rcu *
   include/linux/sched/signal.h:793:37: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct spinlock [usertype] *lock @@     got struct spinlock [noderef] __rcu * @@
   include/linux/sched/signal.h:793:37: sparse:     expected struct spinlock [usertype] *lock
   include/linux/sched/signal.h:793:37: sparse:     got struct spinlock [noderef] __rcu *
   include/linux/sched/signal.h:793:37: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct spinlock [usertype] *lock @@     got struct spinlock [noderef] __rcu * @@
   include/linux/sched/signal.h:793:37: sparse:     expected struct spinlock [usertype] *lock
   include/linux/sched/signal.h:793:37: sparse:     got struct spinlock [noderef] __rcu *
   include/linux/sched/signal.h:793:37: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct spinlock [usertype] *lock @@     got struct spinlock [noderef] __rcu * @@
   include/linux/sched/signal.h:793:37: sparse:     expected struct spinlock [usertype] *lock
   include/linux/sched/signal.h:793:37: sparse:     got struct spinlock [noderef] __rcu *
   include/linux/sched/signal.h:793:37: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct spinlock [usertype] *lock @@     got struct spinlock [noderef] __rcu * @@
   include/linux/sched/signal.h:793:37: sparse:     expected struct spinlock [usertype] *lock
   include/linux/sched/signal.h:793:37: sparse:     got struct spinlock [noderef] __rcu *

vim +685 kernel/time/posix-cpu-timers.c

7b07d15ed1d78cb kernel/time/posix-cpu-timers.c Thomas Gleixner 2026-09-11  676  
^1da177e4c3f415 kernel/posix-cpu-timers.c      Linus Torvalds  2005-04-16  677  /*
7b07d15ed1d78cb kernel/time/posix-cpu-timers.c Thomas Gleixner 2026-09-11  678   * Invoked from posixtimer_exit_task() after PF_EXITING was set in tsk::flags or
7b07d15ed1d78cb kernel/time/posix-cpu-timers.c Thomas Gleixner 2026-09-11  679   * from posixtimer_exec_cleanup().
^1da177e4c3f415 kernel/posix-cpu-timers.c      Linus Torvalds  2005-04-16  680   */
7b07d15ed1d78cb kernel/time/posix-cpu-timers.c Thomas Gleixner 2026-09-11  681  void posix_cpu_timers_exit_task(void)
^1da177e4c3f415 kernel/posix-cpu-timers.c      Linus Torvalds  2005-04-16  682  {
7b07d15ed1d78cb kernel/time/posix-cpu-timers.c Thomas Gleixner 2026-09-11  683  	posix_cpu_timers_exit_work();
7b07d15ed1d78cb kernel/time/posix-cpu-timers.c Thomas Gleixner 2026-09-11  684  
7b07d15ed1d78cb kernel/time/posix-cpu-timers.c Thomas Gleixner 2026-09-11 @685  	guard(spinlock_irq)(&current->sighand->siglock);
7b07d15ed1d78cb kernel/time/posix-cpu-timers.c Thomas Gleixner 2026-09-11  686  	cleanup_timers(&current->posix_cputimers);
^1da177e4c3f415 kernel/posix-cpu-timers.c      Linus Torvalds  2005-04-16  687  }
7b07d15ed1d78cb kernel/time/posix-cpu-timers.c Thomas Gleixner 2026-09-11  688  

:::::: The code at line 685 was first introduced by commit
:::::: 7b07d15ed1d78cb49309754a2d14dacdddb058c7 posix-timers: Handle exit in do_exit() completely

:::::: TO: Thomas Gleixner <tglx@kernel.org>
:::::: CC: Thomas Gleixner <tglx@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
