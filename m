Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797109745;
	b=sEIxJanCOhN9y8fBSG0HBOiZC8RBUBMZZaAHynXLXCwM7607Wtr82ED2gDxxDUTKKaOZ
	 SWgnpY2qQkD27BgB8vaChGSIL87zMPft5RxVzXMVL+igm0hfYXay0SLVAItNRiPoFTt2M
	 q4GvGf8ej4O44Y8XdSzzOT4t4NQ/SxcfhCQXOuxuEHG24mqpswgkyNhr4vGSIQ7q+2N+m
	 Ng8eKl+tm1K2O9Why6UwW4U2HgAYqlLyLDK+J125+pw6CMZ2hcY/NlZNILDIqqqdqh38V
	 4ZU3plA7yD3YdA9u7wAlGzY3xC+Or86Kljb8eYUgw8p0jEcnZiC5vygoDRxNDgxadzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797109745;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Y/8uIpwOpWCcW9UdoMJmnQ5A4xaH7QgEfzOldH/wNsk=;
	b=p+QiR81gsffJ6x6v9G4D9OWdrcYfTsNESDJYBeIZZ+uckDrETyygaQ3ikVgd6yM4jiXA
	 CxHUM4keYVfbrjpuHjmObrXoTuhCF+tlTzq8C4H9V3L0g8JQIRQ2Ki54B64E1p2rugM1P
	 QwUR8UReSfbib83Xh9QN+yoMdH1dCp8DlXAz6Sv1V3sQd/v9ZBjs2V1nsAyzAGNuJXfl9
	 m9IEA97aHo2iKcE0JLmg3diy1ZRAG9v0EP7jGvywn4MF1dK//lCDTxcwWg/u/mY3VX0zS
	 6mKm36FSQr4YWh5pg68g0u6lzXSHlwIhCitCxgoqYgOddfStFxIlVT+rmj/59EK1pCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TTzE20Q+;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 188F6606A31A
	for <oe-kbuild-all@lists.linux.dev>; Sat, 12 Dec 2026 21:09:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 188F6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TTzE20Q+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797109746; x=1828645746;
  h=date:from:to:cc:subject:message-id;
  bh=Y/8uIpwOpWCcW9UdoMJmnQ5A4xaH7QgEfzOldH/wNsk=;
  b=TTzE20Q+KMXlGI9QQ4k96zXUlrNNBWEi5Vw0JXfnkUmNXDv8l4UbBNLd
   6izD1DAKJ/nCRBrhbaDiOd5zkRzsryZV1/A1LaR8MNd6QIrhGWFuA8uEN
   R1vH/RQ9o0yAlrP+jH9job/vEbfN1ODjAQ9Je8go+EuxX21aitnO+P84v
   +fImP90PCKsSwF3SXvjz6+SPEXaK2+ZtqQZE3Ul3L6svr5AoswQHo7ozT
   r+Izjb8nGHLurticvmW6J6NR3ErTIyatj+9kPQu3ieJ++hMwWXL+pNtMq
   4nJu+5o+OMfumMfgqxe+qBOY2OumLb2RcGhTVfR5sjHyqCj2Bf9fW1pm4
   g==;
X-CSE-ConnectionGUID: sIV4L51BQSScZjiAAg+FDQ==
X-CSE-MsgGUID: Id882PwwSdeESjVS0MV57w==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6077919"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6077919"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 13:09:05 -0800
X-CSE-ConnectionGUID: VW2Dxbc/RJuW+wv+KhmukA==
X-CSE-MsgGUID: ajd+6Z1XQiKuL7XS0gYh5Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="16226967"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 12 Dec 2026 13:09:03 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcUKz-000000002EZ-0YX8;
	Sat, 12 Dec 2026 21:09:01 +0000
Date: Sat, 12 Dec 2026 22:08:23 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android15-6.6-2026-04 1/1]
 kernel/sched/core.c:123:1: sparse: sparse: cast removes address space
 '__percpu' of expression
Message-ID: <20261212215958.3koOR3m1-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android15-6.6-2026-04
head:   c0b6c8962abe885f83e97b0159a83a0b12a5fb3f
commit: 51786e2d1bdd897c83474e3f445611d97995e30c [1/1] Merge 61401a8724c2 ("Merge tag 'kbuild-v6.6' of git://git.kernel.org/pub/scm/linux/kernel/git/masahiroy/linux-kbuild") into android-mainline
config: arm-randconfig-r2308-20261212 (https://download.01.org/0day-ci/archive/20261212/20261212215958.3koOR3m1-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 13.5.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261212/20261212215958.3koOR3m1-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261212215958.3koOR3m1-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> kernel/sched/core.c:123:1: sparse: sparse: cast removes address space '__percpu' of expression
   kernel/sched/core.c:1058:38: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct task_struct *curr @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/core.c:1058:38: sparse:     expected struct task_struct *curr
   kernel/sched/core.c:1058:38: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/core.c:2269:33: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct task_struct *p @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/core.c:2269:33: sparse:     expected struct task_struct *p
   kernel/sched/core.c:2269:33: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/core.c:2269:68: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct task_struct *tsk @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/core.c:2269:68: sparse:     expected struct task_struct *tsk
   kernel/sched/core.c:2269:68: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/core.c:5727:38: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct task_struct *curr @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/core.c:5727:38: sparse:     expected struct task_struct *curr
   kernel/sched/core.c:5727:38: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/core.c:6677:14: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct task_struct *prev @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/core.c:6677:14: sparse:     expected struct task_struct *prev
   kernel/sched/core.c:6677:14: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/core.c:7204:17: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/core.c:7204:17: sparse:    struct task_struct *
   kernel/sched/core.c:7204:17: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/core.c:7421:22: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/core.c:7421:22: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/core.c:7421:22: sparse:    struct task_struct *
   kernel/sched/core.c:11685:25: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct task_struct *p @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/core.c:11685:25: sparse:     expected struct task_struct *p
   kernel/sched/core.c:11685:25: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/core.c:2235:38: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/core.c:2235:38: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/core.c:2235:38: sparse:    struct task_struct const *
   kernel/sched/core.c:557:6: sparse: sparse: context imbalance in 'raw_spin_rq_lock_nested' - wrong count at exit
   kernel/sched/core.c:583:6: sparse: sparse: context imbalance in 'raw_spin_rq_trylock' - wrong count at exit
   kernel/sched/core.c:607:6: sparse: sparse: context imbalance in 'raw_spin_rq_unlock' - unexpected unlock
   kernel/sched/core.c:647:36: sparse: sparse: context imbalance in '__task_rq_lock' - wrong count at exit
   kernel/sched/core.c:689:36: sparse: sparse: context imbalance in 'task_rq_lock' - wrong count at exit
   kernel/sched/core.c:2260:33: sparse: sparse: dereference of noderef expression
   kernel/sched/core.c:2261:19: sparse: sparse: dereference of noderef expression
   kernel/sched/core.c:2262:18: sparse: sparse: dereference of noderef expression
   kernel/sched/core.c: note: in included file:
   kernel/sched/sched.h:2148:25: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2148:25: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2148:25: sparse:    struct task_struct *
   kernel/sched/sched.h:2148:25: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2148:25: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2148:25: sparse:    struct task_struct *
   kernel/sched/sched.h:2148:25: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2148:25: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2148:25: sparse:    struct task_struct *
   kernel/sched/core.c:4423:9: sparse: sparse: context imbalance in 'try_to_wake_up' - different lock contexts for basic block
   kernel/sched/core.c:5372:9: sparse: sparse: context imbalance in 'finish_task_switch' - wrong count at exit
   kernel/sched/sched.h:2148:25: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2148:25: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2148:25: sparse:    struct task_struct *
   kernel/sched/sched.h:2312:9: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2312:9: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2312:9: sparse:    struct task_struct *
   kernel/sched/sched.h:2312:9: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2312:9: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2312:9: sparse:    struct task_struct *
   kernel/sched/core.c:5462:9: sparse: sparse: context imbalance in '__schedule' - unexpected unlock
   kernel/sched/sched.h:2148:25: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2148:25: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2148:25: sparse:    struct task_struct *
   kernel/sched/sched.h:2312:9: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2312:9: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2312:9: sparse:    struct task_struct *
   kernel/sched/sched.h:2148:25: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2148:25: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2148:25: sparse:    struct task_struct *
   kernel/sched/sched.h:2312:9: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2312:9: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2312:9: sparse:    struct task_struct *
   kernel/sched/sched.h:2148:25: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2148:25: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2148:25: sparse:    struct task_struct *
   kernel/sched/sched.h:2312:9: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2312:9: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2312:9: sparse:    struct task_struct *
   kernel/sched/core.c:8734:28: sparse: sparse: context imbalance in '__cond_resched_lock' - unexpected unlock
   kernel/sched/core.c:8752:17: sparse: sparse: context imbalance in '__cond_resched_rwlock_read' - unexpected unlock
   kernel/sched/core.c:8770:17: sparse: sparse: context imbalance in '__cond_resched_rwlock_write' - unexpected unlock
   kernel/sched/sched.h:2148:25: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2148:25: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2148:25: sparse:    struct task_struct *
   kernel/sched/sched.h:1634:9: sparse: sparse: context imbalance in 'sched_rr_get_interval' - unexpected unlock

vim +/__percpu +123 kernel/sched/core.c

a056a5bed7fa677 kernel/sched/core.c Qais Yousef    2019-06-04  121  
029632fbb7b7c9d kernel/sched.c      Peter Zijlstra 2011-10-25  122  DEFINE_PER_CPU_SHARED_ALIGNED(struct rq, runqueues);
6b0a9dc6df8d8be kernel/sched/core.c Abhilasha Rao  2020-07-29 @123  EXPORT_SYMBOL_GPL(runqueues);
dc61b1d65e353d6 kernel/sched.c      Peter Zijlstra 2010-06-08  124  

:::::: The code at line 123 was first introduced by commit
:::::: 6b0a9dc6df8d8be21c8d178a01e0711b0fe6ce73 ANDROID: GKI: core: Export for runqueues

:::::: TO: Abhilasha Rao <abhilasha.hv@samsung.corp-partner.google.com>
:::::: CC: Todd Kjos <tkjos@google.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
