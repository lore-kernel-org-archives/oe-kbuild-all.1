Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022643;
	b=PmOu6F5zJQwjizIgGqysS0E3iZ+TGkfGezkbO7RXlMv7OKNHk+PkBAXOnPRG/w1/u73H
	 HWfrT+/nCjNjxAs3xyx8pLmGXkAvgS8sX/q7sOevTo91VLtZgLd2INS4WMq830mwRl2TJ
	 1sQdPKDPzRs0Lw7/aNyeDYAbdDGHJ9GHC4VW1ozRliaDG3O1qZ6ZsQnuY8+RyGKcmqVU0
	 FtkQi2OK8xxGdTibcz48OFmFn05REmpNEOA6iEHZ+Ve1Po3lsFi19bpw113oAXddzUanT
	 iYfD+K/fdO8Ka4SyCa8EONgG9tEdFGVNsHJNUYmgxOeOhg17NqVMwBEIlj+p9IE+Wgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022643;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=IEBOkIu//x2FkYa5Jff4dWDaMa+sybVwOOhkt6OozCk=;
	b=3+aupESP0ArNR03IEcsLIXq2zK43tqVcXnwXsQZbVVyII2SFlzNUtJ5zJ7Mt7/OPe1RH
	 StIr5y+/NqcWA4SJ5Aw6vjYYYdhQ+wP0jYuVQMCJW5Pv3gY+eTlVdo89m2g1YJ/F4tA03
	 xBeQkMfkIgLOE8yAyO0P4g0E4JYuvlf83CZxNHxveQN8xj7ZImw9AfxN6OO6+oJ/TUwsA
	 cTQt18CTSF4/bs8Ohr3qdJeXC4G68T/++JCd5N10I6XDjaiDpoiDMCQX9kggJBe3K7iW5
	 ryA2Ggl7c6QUwUR5RKKLUMVjFAHplPAoklSJ657srLie5wZnjQfnvsRAO/ft4Qq1Wzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eplEblh3;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B63D606A31A
	for <oe-kbuild-all@lists.linux.dev>; Fri, 11 Dec 2026 20:57:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B63D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eplEblh3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797022643; x=1828558643;
  h=date:from:to:cc:subject:message-id;
  bh=IEBOkIu//x2FkYa5Jff4dWDaMa+sybVwOOhkt6OozCk=;
  b=eplEblh30A7AQudY22ljsM+8m48VUBxMS046pccL6K7auvPgTLrl+tbU
   FL7TebOiwkUFudW9L/yWinga3/TQO3z8k6diFQIc/dtBJqPeUnixJfA+e
   IZBow0HP1Vp07WzPlie08oyLLLY8QThDijwRr2OP//uagRASjfJ2UiEE1
   9FQ+60cuJOpWcRVI0M6hdpX2v84ESWU8t2eCJYpIHAT8IW626zb/g8eua
   yFSdc+7COfty30XxJO1R2D+pArKteFoVoqLJ+EdXUQIyNW//O2q0KPZ4W
   ZLBeYmRXMnhsZBcW15xscJmlI+Omo3Am8KKXsUXFTDv+KBTVI4mVr+btU
   w==;
X-CSE-ConnectionGUID: 0BiZ3Ei8Sk+8nKHt2Sg6Rg==
X-CSE-MsgGUID: qxDpu4wHQ5WYIzZmQWcD+A==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6128493"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6128493"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 12:57:23 -0800
X-CSE-ConnectionGUID: OW5H4/djQJa9R+Qd8mNgjA==
X-CSE-MsgGUID: IJTL+sgoTsqCC4CGFn3uOA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15925623"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 11 Dec 2026 12:57:22 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xc7g7-000000001zf-1AXt;
	Fri, 11 Dec 2026 20:57:19 +0000
Date: Fri, 11 Dec 2026 21:56:56 +0100
From: kernel test robot <lkp@intel.com>
To: Peter Zijlstra <peterz@infradead.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [peterz-queue:sched/proxy 6/10]
 kernel/sched/sched.h:2599:40: sparse: sparse: dereference of noderef
 expression
Message-ID: <20261211215137.3Fld5m8o-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/peterz/queue.git sched/proxy
head:   0aabd2a8cd2f806c3836ed64780e9d7bd37eef7b
commit: 5b407546898c65af71f7bd912fbd297893925257 [6/10] sched/proxy: Fix set_cpus_allowed_ptr() vs proxy
config: m68k-randconfig-r2305-20261211 (https://download.01.org/0day-ci/archive/20261211/20261211215137.3Fld5m8o-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 11.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261211/20261211215137.3Fld5m8o-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261211215137.3Fld5m8o-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   kernel/sched/core.c:1225:38: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct task_struct *curr @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/core.c:1225:38: sparse:     expected struct task_struct *curr
   kernel/sched/core.c:1225:38: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/core.c:1339:9: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct sched_domain *[assigned] sd @@     got struct sched_domain [noderef] __rcu *parent @@
   kernel/sched/core.c:1339:9: sparse:     expected struct sched_domain *[assigned] sd
   kernel/sched/core.c:1339:9: sparse:     got struct sched_domain [noderef] __rcu *parent
   kernel/sched/core.c:2333:39: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct task_struct *donor @@     got struct task_struct [noderef] __rcu *donor @@
   kernel/sched/core.c:2333:39: sparse:     expected struct task_struct *donor
   kernel/sched/core.c:2333:39: sparse:     got struct task_struct [noderef] __rcu *donor
   kernel/sched/core.c:2348:65: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct task_struct *tsk @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/core.c:2348:65: sparse:     expected struct task_struct *tsk
   kernel/sched/core.c:2348:65: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/core.c:3788:17: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct sched_domain *[assigned] sd @@     got struct sched_domain [noderef] __rcu *parent @@
   kernel/sched/core.c:3788:17: sparse:     expected struct sched_domain *[assigned] sd
   kernel/sched/core.c:3788:17: sparse:     got struct sched_domain [noderef] __rcu *parent
   kernel/sched/core.c:4092:36: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct task_struct const *p @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/core.c:4092:36: sparse:     expected struct task_struct const *p
   kernel/sched/core.c:4092:36: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/core.c:5896:14: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct task_struct *curr @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/core.c:5896:14: sparse:     expected struct task_struct *curr
   kernel/sched/core.c:5896:14: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/core.c:5897:15: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct task_struct *donor @@     got struct task_struct [noderef] __rcu *donor @@
   kernel/sched/core.c:5897:15: sparse:     expected struct task_struct *donor
   kernel/sched/core.c:5897:15: sparse:     got struct task_struct [noderef] __rcu *donor
   kernel/sched/core.c:7062:17: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/core.c:7062:17: sparse:    struct task_struct *
   kernel/sched/core.c:7062:17: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/core.c:7326:14: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct task_struct *prev @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/core.c:7326:14: sparse:     expected struct task_struct *prev
   kernel/sched/core.c:7326:14: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/core.c:7401:52: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct task_struct *prev_donor @@     got struct task_struct [noderef] __rcu *donor @@
   kernel/sched/core.c:7401:52: sparse:     expected struct task_struct *prev_donor
   kernel/sched/core.c:7401:52: sparse:     got struct task_struct [noderef] __rcu *donor
   kernel/sched/core.c:7417:31: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/core.c:7417:31: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/core.c:7417:31: sparse:    struct task_struct *
   kernel/sched/core.c:7903:17: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/core.c:7903:17: sparse:    struct task_struct *
   kernel/sched/core.c:7903:17: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/core.c:10711:25: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct task_struct *p @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/core.c:10711:25: sparse:     expected struct task_struct *p
   kernel/sched/core.c:10711:25: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/core.c: note: in included file:
   kernel/sched/pelt.h:109:13: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct task_struct const *p @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/pelt.h:109:13: sparse:     expected struct task_struct const *p
   kernel/sched/pelt.h:109:13: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/core.c: note: in included file:
>> kernel/sched/sched.h:2599:40: sparse: sparse: dereference of noderef expression
   kernel/sched/core.c:2328:38: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/core.c:2328:38: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/core.c:2328:38: sparse:    struct task_struct const *
>> kernel/sched/sched.h:2599:40: sparse: sparse: dereference of noderef expression
   kernel/sched/sched.h:2577:25: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2577:25: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2577:25: sparse:    struct task_struct *
   kernel/sched/sched.h:2588:26: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2588:26: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2588:26: sparse:    struct task_struct *
   kernel/sched/sched.h:2924:9: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2924:9: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2924:9: sparse:    struct task_struct *
   kernel/sched/sched.h:2588:26: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2588:26: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2588:26: sparse:    struct task_struct *
   kernel/sched/sched.h:2924:9: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2924:9: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2924:9: sparse:    struct task_struct *
   kernel/sched/sched.h:2924:9: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2924:9: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2924:9: sparse:    struct task_struct *
   kernel/sched/sched.h:2924:9: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2924:9: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2924:9: sparse:    struct task_struct *
   kernel/sched/sched.h:2588:26: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2588:26: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2588:26: sparse:    struct task_struct *
   kernel/sched/sched.h:2924:9: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2924:9: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2924:9: sparse:    struct task_struct *
   kernel/sched/sched.h:2924:9: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2924:9: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2924:9: sparse:    struct task_struct *
   kernel/sched/sched.h:2577:25: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2577:25: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2577:25: sparse:    struct task_struct *
   kernel/sched/sched.h:2577:25: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2577:25: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2577:25: sparse:    struct task_struct *
   kernel/sched/sched.h:2577:25: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2577:25: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2577:25: sparse:    struct task_struct *
   kernel/sched/sched.h:2924:9: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2924:9: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2924:9: sparse:    struct task_struct *
   kernel/sched/sched.h:2924:9: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2924:9: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2924:9: sparse:    struct task_struct *
   kernel/sched/sched.h:2588:26: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2588:26: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2588:26: sparse:    struct task_struct *
   kernel/sched/sched.h:2901:9: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2901:9: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2901:9: sparse:    struct task_struct *

vim +2599 kernel/sched/sched.h

  2590	
  2591	static inline bool task_in_donor_chain(struct rq *rq, struct task_struct *p)
  2592	{
  2593		lockdep_assert_rq_held(rq);
  2594	
  2595	#ifdef CONFIG_SCHED_PROXY_EXEC
  2596		if (!sched_proxy_exec())
  2597			return false;
  2598	
> 2599		for (struct task_struct *d = rq->curr->blocked_donor;
  2600		     d; d = d->blocked_donor) {
  2601			if (d == p)
  2602				return true;
  2603		}
  2604	#endif
  2605		return false;
  2606	}
  2607	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
