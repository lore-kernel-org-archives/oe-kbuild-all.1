Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798552413;
	b=2+E4DmsCBQxA41DN8rrNfj+9EI1OPlzoPDHEYZ2CbmNB8ZQQEnrHF+392SWJCw9MK7oU
	 m1bWsiL6xrp2bhFNo4zusylR1ixxEA9prgdigDECYuQ9ii7Px1KeLWXCz9PyZTQfAk+KN
	 1HjzLjesxF/DzPsDIcNRtou0g4wf2aZ8PRs5xhk6dtDidstyptbbpiSl62iXRzfnwae4q
	 Zgo+EzZG7LG1Udw9erieXj+DBXMIA3/4jcZ7xVQijDa3bSDuYFazwKHeSLZpDxGLGEHbV
	 /LMmMClwTkVRAaMt36YZmkp3fEVR5vpdt0usgJpvY1CkKRBHBm55yNrxI5ez9wEfdZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552413;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=A0Iel+hPxCbhVw+HsDi0FOvufK/4HVXzttXMKXyHSIo=;
	b=efiJ6o4AugBpBj4sLQEl1HDEtJOWz/8L/fW5NMUtR/pVO/NMBcrsmDMl2q0dkOqERKRb
	 1lIDkvS8prFlXkFl7WPGsle0hFRr6p0OXQUWUqX+sA7Kk52w5k5bDlYj0j1GYwCxPx4ot
	 FpQhTovXKQiqpbKHd3IWHl+4NKBIN3ZJng3dfaVAhg6JteSiokQqHe6HTSLhuaQNpWgNg
	 CyqumMUKZ+AUHOSfQuXuWobh4utrujHKcY/C/K1xI3nL6pfB8kOFM9O322WEWUudRTsyI
	 8eEsLoNlftRsNxaGyg0GSP/e1hBwI4+/y+iAQ4pxxRcwaDDOpS4RTD5dULAPBD5FyFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J1NEL7Q1;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8424E606A31F
	for <oe-kbuild-all@lists.linux.dev>; Tue, 29 Dec 2026 13:53:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8424E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J1NEL7Q1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798552413; x=1830088413;
  h=date:from:to:cc:subject:message-id;
  bh=A0Iel+hPxCbhVw+HsDi0FOvufK/4HVXzttXMKXyHSIo=;
  b=J1NEL7Q14MQ/UujJ1xyOB4rpvWJs+Mq6mYF0WJsTiWsop0yyoQM/abZ1
   abJUgcAp44h+M5s1I6lWQLJgOL2QuLFVAsBYa0/ieyARwbynrCv39CRez
   j7KTnWtgchm19Nx/gJBOJEYaUSpHlvaxK8qqfME+1WCTi8b/AtwIAYfR3
   zKAX4MiQ0WLx/XRBmZlXWKPdAkPOg4eDHDOjfZP6xqfhr78cL5bg3mbGG
   5m+qm4+y3jghUben25zatVQ9Mf4AD97iOkynFP4jskdl2KWGplyXoCyV5
   L/YM4Sqaqtl3BFR2YOJnFzop/ThEFFS85tGmAhaW51qJFRLqWUOh99VhN
   g==;
X-CSE-ConnectionGUID: wPN7uWraRiSznpNMBtO2Yg==
X-CSE-MsgGUID: OT+2AJ3XQyeYmS+fytaPdQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7371442"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7371442"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 05:53:27 -0800
X-CSE-ConnectionGUID: BlHcBMJmTSi1dKwEEF9vaA==
X-CSE-MsgGUID: wd8p6KtcQ3iAb7lPsG1Azw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="20989981"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 29 Dec 2026 05:53:00 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiXdJ-000000004E3-3aO5;
	Tue, 29 Dec 2026 13:52:57 +0000
Date: Tue, 29 Dec 2026 14:52:13 +0100
From: kernel test robot <lkp@intel.com>
To: steven@liquorix.net
Cc: oe-kbuild-all@lists.linux.dev
Subject: [zen:7.4/prjc 681/745] kernel/sched/alt_core.c:500:33:
 sparse: sparse: incorrect type in argument 1 (different address spaces)
Message-ID: <20261229144227.DPPTma5X-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Alfred,

First bad commit (maybe != root cause):

tree:   https://github.com/zen-kernel/zen-kernel 7.4/prjc
head:   4ca340032d74bf11958c056b8f2785b8029acefb
commit: 43af57f0b72cbdb7c6b2f4bee4f2cb7b6b28b2d8 [681/745] sched/alt: [Sync] a5576ebce920 sched: Convert paravirt_steal to new static key APIs
config: i386-randconfig-2300-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229144227.DPPTma5X-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261229/20261229144227.DPPTma5X-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261229144227.DPPTma5X-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   kernel/sched/alt_core.c:114:1: sparse: sparse: symbol 'sched_cpu_topo_end_mask' was not declared. Should it be static?
>> kernel/sched/alt_core.c:500:33: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct task_struct *task @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/alt_core.c:500:33: sparse:     expected struct task_struct *task
   kernel/sched/alt_core.c:500:33: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/alt_core.c:2539:36: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct task_struct const *p @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/alt_core.c:2539:36: sparse:     expected struct task_struct const *p
   kernel/sched/alt_core.c:2539:36: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/alt_core.c:5756:43: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct task_struct *push_task @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/alt_core.c:5756:43: sparse:     expected struct task_struct *push_task
   kernel/sched/alt_core.c:5756:43: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/alt_core.c:3848:14: sparse: sparse: symbol 'nr_iowait_cpu' was not declared. Should it be static?
   kernel/sched/alt_core.c:3958:15: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/alt_core.c:3958:15: sparse:    struct task_struct *
   kernel/sched/alt_core.c:3958:15: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/alt_core.c:4052:14: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct task_struct *curr @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/alt_core.c:4052:14: sparse:     expected struct task_struct *curr
   kernel/sched/alt_core.c:4052:14: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/alt_core.c:4687:14: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct task_struct *prev @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/alt_core.c:4687:14: sparse:     expected struct task_struct *prev
   kernel/sched/alt_core.c:4687:14: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/alt_core.c:5187:17: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/alt_core.c:5187:17: sparse:    struct task_struct *
   kernel/sched/alt_core.c:5187:17: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/alt_core.c:5613:25: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct task_struct *p @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/alt_core.c:5613:25: sparse:     expected struct task_struct *p
   kernel/sched/alt_core.c:5613:25: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/alt_core.c:1864:38: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/alt_core.c:1864:38: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/alt_core.c:1864:38: sparse:    struct task_struct const *
   kernel/sched/alt_core.c:936:38: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct task_struct *curr @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/alt_core.c:936:38: sparse:     expected struct task_struct *curr
   kernel/sched/alt_core.c:936:38: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/alt_core.c:936:38: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct task_struct *curr @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/alt_core.c:936:38: sparse:     expected struct task_struct *curr
   kernel/sched/alt_core.c:936:38: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/alt_core.c:1158:37: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/alt_core.c:1158:37: sparse:    struct task_struct *
   kernel/sched/alt_core.c:1158:37: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/alt_core.c:1864:38: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/alt_core.c:1864:38: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/alt_core.c:1864:38: sparse:    struct task_struct const *
   kernel/sched/alt_core.c:1158:37: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/alt_core.c:1158:37: sparse:    struct task_struct *
   kernel/sched/alt_core.c:1158:37: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/alt_core.c:1158:37: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/alt_core.c:1158:37: sparse:    struct task_struct *
   kernel/sched/alt_core.c:1158:37: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/alt_core.c:936:38: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct task_struct *curr @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/alt_core.c:936:38: sparse:     expected struct task_struct *curr
   kernel/sched/alt_core.c:936:38: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/alt_core.c:1158:37: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/alt_core.c:1158:37: sparse:    struct task_struct *
   kernel/sched/alt_core.c:1158:37: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/alt_core.c:3149:11: sparse: sparse: dereference of noderef expression
   kernel/sched/alt_core.c:3150:27: sparse: sparse: dereference of noderef expression
   kernel/sched/alt_core.c:3152:28: sparse: sparse: dereference of noderef expression
   kernel/sched/alt_core.c:3152:28: sparse: sparse: dereference of noderef expression
   kernel/sched/alt_core.c:936:38: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct task_struct *curr @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/alt_core.c:936:38: sparse:     expected struct task_struct *curr
   kernel/sched/alt_core.c:936:38: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/alt_core.c:1158:37: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/alt_core.c:1158:37: sparse:    struct task_struct *
   kernel/sched/alt_core.c:1158:37: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/alt_core.c: note: in included file (through kernel/sched/sched.h):
   kernel/sched/alt_sched.h:334:25: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/alt_sched.h:334:25: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/alt_sched.h:334:25: sparse:    struct task_struct *
   kernel/sched/alt_core.c:936:38: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct task_struct *curr @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/alt_core.c:936:38: sparse:     expected struct task_struct *curr
   kernel/sched/alt_core.c:936:38: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/alt_core.c:3971:35: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct task_struct *p @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/alt_core.c:3971:35: sparse:     expected struct task_struct *p
   kernel/sched/alt_core.c:3971:35: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/alt_core.c:4391:42: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct task_struct *skip @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/alt_core.c:4391:42: sparse:     expected struct task_struct *skip
   kernel/sched/alt_core.c:4391:42: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/alt_core.c:4523:34: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct task_struct *p @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/alt_core.c:4523:34: sparse:     expected struct task_struct *p
   kernel/sched/alt_core.c:4523:34: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/alt_core.c:1158:37: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/alt_core.c:1158:37: sparse:    struct task_struct *
   kernel/sched/alt_core.c:1158:37: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/alt_sched.h:334:25: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/alt_sched.h:334:25: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/alt_sched.h:334:25: sparse:    struct task_struct *
   kernel/sched/alt_core.c:1158:37: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/alt_core.c:1158:37: sparse:    struct task_struct *
   kernel/sched/alt_core.c:1158:37: sparse:    struct task_struct [noderef] __rcu *

vim +500 kernel/sched/alt_core.c

91b24b774114a2 Alfred Chen 2021-09-02  463  
0caf777acd1c11 Alfred Chen 2019-08-19  464  /*
0caf777acd1c11 Alfred Chen 2019-08-19  465   * RQ-clock updating methods:
0caf777acd1c11 Alfred Chen 2019-08-19  466   */
0caf777acd1c11 Alfred Chen 2019-08-19  467  
0caf777acd1c11 Alfred Chen 2019-08-19  468  static void update_rq_clock_task(struct rq *rq, s64 delta)
0caf777acd1c11 Alfred Chen 2019-08-19  469  {
0caf777acd1c11 Alfred Chen 2019-08-19  470  /*
0caf777acd1c11 Alfred Chen 2019-08-19  471   * In theory, the compile should just see 0 here, and optimize out the call
0caf777acd1c11 Alfred Chen 2019-08-19  472   * to sched_rt_avg_update. But I don't trust it...
0caf777acd1c11 Alfred Chen 2019-08-19  473   */
0caf777acd1c11 Alfred Chen 2019-08-19  474  	s64 __maybe_unused steal = 0, irq_delta = 0;
0caf777acd1c11 Alfred Chen 2019-08-19  475  
0caf777acd1c11 Alfred Chen 2019-08-19  476  #ifdef CONFIG_IRQ_TIME_ACCOUNTING
c475ba85ecc910 Alfred Chen 2025-03-07  477  	if (irqtime_enabled()) {
0caf777acd1c11 Alfred Chen 2019-08-19  478  		irq_delta = irq_time_read(cpu_of(rq)) - rq->prev_irq_time;
0caf777acd1c11 Alfred Chen 2019-08-19  479  
0caf777acd1c11 Alfred Chen 2019-08-19  480  		/*
0caf777acd1c11 Alfred Chen 2019-08-19  481  		 * Since irq_time is only updated on {soft,}irq_exit, we might run into
0caf777acd1c11 Alfred Chen 2019-08-19  482  		 * this case when a previous update_rq_clock() happened inside a
aa9fc912638a1f Alfred Chen 2024-09-13  483  		 * {soft,}IRQ region.
0caf777acd1c11 Alfred Chen 2019-08-19  484  		 *
0caf777acd1c11 Alfred Chen 2019-08-19  485  		 * When this happens, we stop ->clock_task and only update the
0caf777acd1c11 Alfred Chen 2019-08-19  486  		 * prev_irq_time stamp to account for the part that fit, so that a next
0caf777acd1c11 Alfred Chen 2019-08-19  487  		 * update will consume the rest. This ensures ->clock_task is
0caf777acd1c11 Alfred Chen 2019-08-19  488  		 * monotonic.
0caf777acd1c11 Alfred Chen 2019-08-19  489  		 *
aa9fc912638a1f Alfred Chen 2024-09-13  490  		 * It does however cause some slight miss-attribution of {soft,}IRQ
0caf777acd1c11 Alfred Chen 2019-08-19  491  		 * time, a more accurate solution would be to update the irq_time using
0caf777acd1c11 Alfred Chen 2019-08-19  492  		 * the current rq->clock timestamp, except that would require using
0caf777acd1c11 Alfred Chen 2019-08-19  493  		 * atomic ops.
0caf777acd1c11 Alfred Chen 2019-08-19  494  		 */
0caf777acd1c11 Alfred Chen 2019-08-19  495  		if (irq_delta > delta)
0caf777acd1c11 Alfred Chen 2019-08-19  496  			irq_delta = delta;
0caf777acd1c11 Alfred Chen 2019-08-19  497  
0caf777acd1c11 Alfred Chen 2019-08-19  498  		rq->prev_irq_time += irq_delta;
0caf777acd1c11 Alfred Chen 2019-08-19  499  		delta -= irq_delta;
7ee4857ae56185 Alfred Chen 2023-06-08 @500  		delayacct_irq(rq->curr, irq_delta);
c475ba85ecc910 Alfred Chen 2025-03-07  501  	}
0caf777acd1c11 Alfred Chen 2019-08-19  502  #endif
0caf777acd1c11 Alfred Chen 2019-08-19  503  #ifdef CONFIG_PARAVIRT_TIME_ACCOUNTING
43af57f0b72cbd Alfred Chen 2026-12-04  504  	if (static_branch_unlikely(&paravirt_steal_rq_enabled)) {
37f90d5c1c01dc Alfred Chen 2025-03-07  505  		u64 prev_steal;
37f90d5c1c01dc Alfred Chen 2025-03-07  506  
37f90d5c1c01dc Alfred Chen 2025-03-07  507  		steal = prev_steal = paravirt_steal_clock(cpu_of(rq));
0caf777acd1c11 Alfred Chen 2019-08-19  508  		steal -= rq->prev_steal_time_rq;
0caf777acd1c11 Alfred Chen 2019-08-19  509  
0caf777acd1c11 Alfred Chen 2019-08-19  510  		if (unlikely(steal > delta))
0caf777acd1c11 Alfred Chen 2019-08-19  511  			steal = delta;
0caf777acd1c11 Alfred Chen 2019-08-19  512  
37f90d5c1c01dc Alfred Chen 2025-03-07  513  		rq->prev_steal_time_rq = prev_steal;
0caf777acd1c11 Alfred Chen 2019-08-19  514  		delta -= steal;
0caf777acd1c11 Alfred Chen 2019-08-19  515  	}
0caf777acd1c11 Alfred Chen 2019-08-19  516  #endif
0caf777acd1c11 Alfred Chen 2019-08-19  517  
0caf777acd1c11 Alfred Chen 2019-08-19  518  	rq->clock_task += delta;
0caf777acd1c11 Alfred Chen 2019-08-19  519  

:::::: The code at line 500 was first introduced by commit
:::::: 7ee4857ae561851034d4fc6f9ef2e34b3d8782e6 sched/alt: [Sync] a3b2aeac9d15 delayacct: track delays from IRQ/SOFTIRQ

:::::: TO: Alfred Chen <cchalpha@gmail.com>
:::::: CC: Alfred Chen <cchalpha@gmail.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
