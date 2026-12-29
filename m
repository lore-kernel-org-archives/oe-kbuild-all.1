Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798554439;
	b=QC8ZxKlIgoO5aoYfZiZMuvB7IT8ZgPqSjACh4DqX6ASXAhF6MBIemjGsHaz32AHpboqq
	 8V9hTv9opj3YskZgMRk6c9PUAEVHJANQfa4+QOPREdIScUMWRMyrS5b+KIX/UfmIOaPby
	 VpWfsxpkI6vleYcbJJbMvD5HJfVggr3+AL+JWfXbL5C7Q2+qX3YVn+FegEv/MkkwJP0rU
	 hcyMcWmJ5YIRyc/nXWQQz99UC3ZH5nvnFSot8dWmimf2XGYCGFpO/MIarR0OSeYBaIhN6
	 nKL9TKPePs00X3eA/x2mT8wxFX0kRIxxXGohUWYMvyrG6L2ZkacJbfzqu4qFVBghWUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798554439;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=1ZfP9Ydya21mEp0gkNKMQmF9+ZDDw/TPJ91R5gxCSjQ=;
	b=dUo2tjADgAOny6ZfS1998PQTtCNK3NH8D20DrUY9psUJ86acIGZhRzIhqSeJ+AbSLJrx
	 /wpzPwb1rsF95pLh6yqmPX2SmGc4AwL40Vr8FYMgCr7Xy5GeqE4ngJb8Ts7qncTl/0Wif
	 9UW8Vmpc6OOQwQwIxhY80F2/ScqnGlHihsp1czIyeyViyr7puO5qL4H/IJxFVjOLbnxJp
	 9l7+fn50+0f9/1WG+w2P5/36fMmK4lVelA/hE9uGx/zxcexC4M3/w9KLJoGUiC6e9eF5Y
	 +hM7KTJzo7tvWgEEH61VM7V2Zh48s9jMhZhjueR7n1w7Eqp5eWH6dytp6C9JzGaxGJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ThJiMESq;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26C54606A31F
	for <oe-kbuild-all@lists.linux.dev>; Tue, 29 Dec 2026 14:27:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26C54606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ThJiMESq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798554440; x=1830090440;
  h=date:from:to:cc:subject:message-id;
  bh=1ZfP9Ydya21mEp0gkNKMQmF9+ZDDw/TPJ91R5gxCSjQ=;
  b=ThJiMESqJyi373mcnIrhg8g/r1MRJcdM9eqY3Q61iGNtvckG/xbruXXa
   7RMPcuWsrv4ph4j4pz8nO0W4fCMo6ekR9E2QR+GEtynPwj7Lb4d+dflzd
   rlNzdET/+Ti020qIPItYkwa1+p3XCvSm8czal8GUU+ZR+AvJMJ7P9RFR8
   ZkwtRDAcIeHpmKfW82QQ+7jx90sDsz+E9aEVFe+sGSPtub4UfnaHLCA4B
   naDgKDqp8lOX2c5FyGtYkKgNRQeoSMNw3SKopOulzSzgxrpun5ObgJViM
   HWYdmCtGM4KzDwcZMJnUU9/u08sKDeFOBqlwFKJoigrcFMBajucgVysHz
   Q==;
X-CSE-ConnectionGUID: r6qYri4gRVK1rlYXAc5ejQ==
X-CSE-MsgGUID: zDvD1N9HQNuC7UuKFZoXvQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7081472"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7081472"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 06:04:02 -0800
X-CSE-ConnectionGUID: QRmcebvbTbSdcVX5WP40/Q==
X-CSE-MsgGUID: 2o6BByyPTRyZeWhfq2gfWA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="20749190"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 29 Dec 2026 06:04:01 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiXny-000000004EV-0uTb;
	Tue, 29 Dec 2026 14:03:58 +0000
Date: Tue, 29 Dec 2026 15:03:11 +0100
From: kernel test robot <lkp@intel.com>
To: steven@liquorix.net
Cc: oe-kbuild-all@lists.linux.dev
Subject: [zen:7.4/prjc 681/745] kernel/sched/alt_core.c:2539:36:
 sparse: sparse: incorrect type in argument 1 (different address spaces)
Message-ID: <20261229150232.GbowfDJl-lkp@intel.com>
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
config: x86_64-randconfig-2302-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229150232.GbowfDJl-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261229/20261229150232.GbowfDJl-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261229150232.GbowfDJl-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> kernel/sched/alt_core.c:114:1: sparse: sparse: symbol 'sched_cpu_topo_end_mask' was not declared. Should it be static?
>> kernel/sched/alt_core.c:2539:36: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct task_struct const *p @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/alt_core.c:2539:36: sparse:     expected struct task_struct const *p
   kernel/sched/alt_core.c:2539:36: sparse:     got struct task_struct [noderef] __rcu *curr
>> kernel/sched/alt_core.c:5756:43: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct task_struct *push_task @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/alt_core.c:5756:43: sparse:     expected struct task_struct *push_task
   kernel/sched/alt_core.c:5756:43: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/alt_core.c:3848:14: sparse: sparse: symbol 'nr_iowait_cpu' was not declared. Should it be static?
>> kernel/sched/alt_core.c:3958:15: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/alt_core.c:3958:15: sparse:    struct task_struct *
   kernel/sched/alt_core.c:3958:15: sparse:    struct task_struct [noderef] __rcu *
>> kernel/sched/alt_core.c:4052:14: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct task_struct *curr @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/alt_core.c:4052:14: sparse:     expected struct task_struct *curr
   kernel/sched/alt_core.c:4052:14: sparse:     got struct task_struct [noderef] __rcu *curr
>> kernel/sched/alt_core.c:4687:14: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct task_struct *prev @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/alt_core.c:4687:14: sparse:     expected struct task_struct *prev
   kernel/sched/alt_core.c:4687:14: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/alt_core.c:5187:17: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/alt_core.c:5187:17: sparse:    struct task_struct *
   kernel/sched/alt_core.c:5187:17: sparse:    struct task_struct [noderef] __rcu *
>> kernel/sched/alt_core.c:5613:25: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct task_struct *p @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/alt_core.c:5613:25: sparse:     expected struct task_struct *p
   kernel/sched/alt_core.c:5613:25: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/alt_core.c:1864:38: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/alt_core.c:1864:38: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/alt_core.c:1864:38: sparse:    struct task_struct const *
>> kernel/sched/alt_core.c:936:38: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct task_struct *curr @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/alt_core.c:936:38: sparse:     expected struct task_struct *curr
   kernel/sched/alt_core.c:936:38: sparse:     got struct task_struct [noderef] __rcu *curr
>> kernel/sched/alt_core.c:936:38: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct task_struct *curr @@     got struct task_struct [noderef] __rcu *curr @@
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
>> kernel/sched/alt_core.c:936:38: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct task_struct *curr @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/alt_core.c:936:38: sparse:     expected struct task_struct *curr
   kernel/sched/alt_core.c:936:38: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/alt_core.c:1158:37: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/alt_core.c:1158:37: sparse:    struct task_struct *
   kernel/sched/alt_core.c:1158:37: sparse:    struct task_struct [noderef] __rcu *
>> kernel/sched/alt_core.c:3149:11: sparse: sparse: dereference of noderef expression
   kernel/sched/alt_core.c:3150:27: sparse: sparse: dereference of noderef expression
   kernel/sched/alt_core.c:3152:28: sparse: sparse: dereference of noderef expression
   kernel/sched/alt_core.c:3152:28: sparse: sparse: dereference of noderef expression
>> kernel/sched/alt_core.c:936:38: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct task_struct *curr @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/alt_core.c:936:38: sparse:     expected struct task_struct *curr
   kernel/sched/alt_core.c:936:38: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/alt_core.c:1158:37: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/alt_core.c:1158:37: sparse:    struct task_struct *
   kernel/sched/alt_core.c:1158:37: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/alt_core.c: note: in included file (through kernel/sched/sched.h):
   kernel/sched/alt_sched.h:334:25: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/alt_sched.h:334:25: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/alt_sched.h:334:25: sparse:    struct task_struct *
>> kernel/sched/alt_core.c:936:38: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct task_struct *curr @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/alt_core.c:936:38: sparse:     expected struct task_struct *curr
   kernel/sched/alt_core.c:936:38: sparse:     got struct task_struct [noderef] __rcu *curr
>> kernel/sched/alt_core.c:3971:35: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct task_struct *p @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/alt_core.c:3971:35: sparse:     expected struct task_struct *p
   kernel/sched/alt_core.c:3971:35: sparse:     got struct task_struct [noderef] __rcu *curr
>> kernel/sched/alt_core.c:4391:42: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct task_struct *skip @@     got struct task_struct [noderef] __rcu *curr @@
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

vim +2539 kernel/sched/alt_core.c

ee40c4c7ad5a87 Alfred Chen 2020-07-31  2531  
0caf777acd1c11 Alfred Chen 2019-08-19  2532  void wake_up_if_idle(int cpu)
0caf777acd1c11 Alfred Chen 2019-08-19  2533  {
0caf777acd1c11 Alfred Chen 2019-08-19  2534  	struct rq *rq = cpu_rq(cpu);
0caf777acd1c11 Alfred Chen 2019-08-19  2535  
260725f6f2175e Alfred Chen 2024-01-05  2536  	guard(rcu)();
260725f6f2175e Alfred Chen 2024-01-05  2537  	if (is_idle_task(rcu_dereference(rq->curr))) {
260725f6f2175e Alfred Chen 2024-01-05  2538  		guard(raw_spinlock_irqsave)(&rq->lock);
0caf777acd1c11 Alfred Chen 2019-08-19 @2539  		if (is_idle_task(rq->curr))
78af3df638234f Alfred Chen 2022-03-26  2540  			resched_curr(rq);
260725f6f2175e Alfred Chen 2024-01-05  2541  	}
0caf777acd1c11 Alfred Chen 2019-08-19  2542  }
0caf777acd1c11 Alfred Chen 2019-08-19  2543  

:::::: The code at line 2539 was first introduced by commit
:::::: 0caf777acd1c117aaefefbff22d9147bc4ef6a83 Project C v5.7.5-r2

:::::: TO: Alfred Chen <cchalpha@gmail.com>
:::::: CC: Alfred Chen <cchalpha@gmail.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
