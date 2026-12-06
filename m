Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556477;
	b=kVVWmalpwZx1Rm/SNFcPHjDia0SCyu3OFNfYq+26y0cbAR4Y/oAed/WmPlBAPaAtcDrd
	 jtg7SBOe6tGL7gjMlaWSI6IO519bKF0DwB5nIbgUQgxn/o6jsjU2/qGQQMYu5J8GOi5Uy
	 mTsTlj6Bv+cpQKQZ8ciGuag6M0hPAtu3I5vrmRXQJdFbzcM2ptX0z8t5miEoWcOA70W0O
	 scdgArx8s1zkk3mw7BzOoqVYHo7Zim/jRf5NCRumj6Qgl0YEAZWd/g2NLfnnZ8CbGNvTn
	 H7y5U5gp6OGAJCYbe05CIG4k7akn/Qn2g++j2SSRZEJZjQAjFeg2aktn7iFL6JjR6JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556477;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=f8WAyQ95buqh09XUpvTuviYWAKwRT8X9BTErkE3ykPY=;
	b=WUE+OxOFOCLKt7cIV9cFlh5GzyeeKvMdSeWNjk7vT136WwveXFrBdgYO4hLjkaC+fis8
	 ejuzh3FdtlQxYc6/k6c4gvRdeLphnnM586YMz2ObGTBdf3oeqVUMR5OMtTP+nYpWOhP4Q
	 6fQiOzc3Lc+jvYGuAL05VuiFnyTKzj/LWsgi492gIbbTFM2ofRmdHegPN6WeF1OQ5zUf3
	 kmIgyJqFq+C1mgtFHqRgS47eQMYiniSmhb4rRvpLl9AsrPUSlscveyVvCjyTWTI03g9+4
	 PAQQUkxTez5IA1JJBkzyqpLTG4RcQYWDnWJ51tFkNOnwIzNzUPzefvAXWoT9UbqyT7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EqE6Rbwq;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37100606A698
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 11:27:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37100606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EqE6Rbwq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556477; x=1828092477;
  h=date:from:to:cc:subject:message-id;
  bh=f8WAyQ95buqh09XUpvTuviYWAKwRT8X9BTErkE3ykPY=;
  b=EqE6RbwqGEkKTY/66TrK6VgyaSFSR0g7ufHkyMJHCIP2NreYIwo7D4MI
   dePjCyn7vPpmyJORUCBYWSYZkEr7T9s8ULLxvlT+AFodqbc9YXUZ34hrY
   FguuGszDV7z7ZxFxrwDtSJXm/xBoebthWnuzrDiu+WBJUdGek+Bvcj88F
   CiH+s5R2/xKyKsOfwXOzoH+9YR0GQukArQ3pVloce425Ola0iNnn5ikfG
   nbo6tGjLzqyddBZWNIXRsJKxF7RIV09tsYiFeSlxX6whKYg40k7VKsUCE
   BYVsX8XTxega2QLs4+xNn4ByZA9c/pSYR/Uc1VLE8RDMAeFd6yoD27x+y
   A==;
X-CSE-ConnectionGUID: yeyRjQfBRsKwN4hDswGecQ==
X-CSE-MsgGUID: met/ZB3eS32OM7uniZ9uyw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5384247"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5384247"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:27:54 -0800
X-CSE-ConnectionGUID: OCCWbXI4Q2GTbidJEYzbmw==
X-CSE-MsgGUID: 91kJQYuJTOCc7HPMotPVpg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14498752"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 06 Dec 2026 03:27:52 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAPG-000000004sn-1168;
	Sun, 06 Dec 2026 11:27:50 +0000
Date: Sun, 06 Dec 2026 12:27:09 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android17-6.18 0/1]
 kernel/sched/fair.c:8997:14: sparse: sparse: incorrect type in assignment
 (different address spaces)
Message-ID: <20261204080357.97a6l1W6-lkp@intel.com>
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
commit: c5c86c524cdc66dfa5514855826d380b85ce7abd [0/1] FROMLIST: sched: Rework pick_next_task() and prev_balance() to avoid stale prev references
config: x86_64-randconfig-2300-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204080357.97a6l1W6-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204080357.97a6l1W6-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204080357.97a6l1W6-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   kernel/sched/fair.c:1213:49: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct task_struct *running @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/fair.c:1213:49: sparse:     expected struct task_struct *running
   kernel/sched/fair.c:1213:49: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/fair.c:1247:33: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected struct sched_entity *se @@     got struct sched_entity [noderef] __rcu * @@
   kernel/sched/fair.c:1247:33: sparse:     expected struct sched_entity *se
   kernel/sched/fair.c:1247:33: sparse:     got struct sched_entity [noderef] __rcu *
   kernel/sched/fair.c:1305:34: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct sched_entity const *se @@     got struct sched_entity [noderef] __rcu * @@
   kernel/sched/fair.c:1305:34: sparse:     expected struct sched_entity const *se
   kernel/sched/fair.c:1305:34: sparse:     got struct sched_entity [noderef] __rcu *
   kernel/sched/fair.c:13025:9: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct sched_domain *[assigned] sd @@     got struct sched_domain [noderef] __rcu *parent @@
   kernel/sched/fair.c:13025:9: sparse:     expected struct sched_domain *[assigned] sd
   kernel/sched/fair.c:13025:9: sparse:     got struct sched_domain [noderef] __rcu *parent
   kernel/sched/fair.c:6883:39: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct task_struct *donor @@     got struct task_struct [noderef] __rcu *donor @@
   kernel/sched/fair.c:6883:39: sparse:     expected struct task_struct *donor
   kernel/sched/fair.c:6883:39: sparse:     got struct task_struct [noderef] __rcu *donor
   kernel/sched/fair.c:7092:58: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected struct task_struct *p @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/fair.c:7092:58: sparse:     expected struct task_struct *p
   kernel/sched/fair.c:7092:58: sparse:     got struct task_struct [noderef] __rcu *curr
   kernel/sched/fair.c:8494:20: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct sched_domain *[assigned] sd @@     got struct sched_domain [noderef] __rcu *parent @@
   kernel/sched/fair.c:8494:20: sparse:     expected struct sched_domain *[assigned] sd
   kernel/sched/fair.c:8494:20: sparse:     got struct sched_domain [noderef] __rcu *parent
   kernel/sched/fair.c:8707:9: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct sched_domain *[assigned] tmp @@     got struct sched_domain [noderef] __rcu *parent @@
   kernel/sched/fair.c:8707:9: sparse:     expected struct sched_domain *[assigned] tmp
   kernel/sched/fair.c:8707:9: sparse:     got struct sched_domain [noderef] __rcu *parent
   kernel/sched/fair.c:8849:39: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct task_struct *donor @@     got struct task_struct [noderef] __rcu *donor @@
   kernel/sched/fair.c:8849:39: sparse:     expected struct task_struct *donor
   kernel/sched/fair.c:8849:39: sparse:     got struct task_struct [noderef] __rcu *donor
   kernel/sched/fair.c:8883:37: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct task_struct *tsk @@     got struct task_struct [noderef] __rcu *curr @@
   kernel/sched/fair.c:8883:37: sparse:     expected struct task_struct *tsk
   kernel/sched/fair.c:8883:37: sparse:     got struct task_struct [noderef] __rcu *curr
>> kernel/sched/fair.c:8997:14: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct task_struct *prev @@     got struct task_struct [noderef] __rcu *donor @@
   kernel/sched/fair.c:8997:14: sparse:     expected struct task_struct *prev
   kernel/sched/fair.c:8997:14: sparse:     got struct task_struct [noderef] __rcu *donor
   kernel/sched/fair.c:9117:38: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct task_struct *curr @@     got struct task_struct [noderef] __rcu *donor @@
   kernel/sched/fair.c:9117:38: sparse:     expected struct task_struct *curr
   kernel/sched/fair.c:9117:38: sparse:     got struct task_struct [noderef] __rcu *donor
   kernel/sched/fair.c:10176:40: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct sched_domain *child @@     got struct sched_domain [noderef] __rcu *child @@
   kernel/sched/fair.c:10176:40: sparse:     expected struct sched_domain *child
   kernel/sched/fair.c:10176:40: sparse:     got struct sched_domain [noderef] __rcu *child
   kernel/sched/fair.c:10804:22: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/fair.c:10804:22: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/fair.c:10804:22: sparse:    struct task_struct *
   kernel/sched/fair.c:12257:9: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct sched_domain *[assigned] sd @@     got struct sched_domain [noderef] __rcu *parent @@
   kernel/sched/fair.c:12257:9: sparse:     expected struct sched_domain *[assigned] sd
   kernel/sched/fair.c:12257:9: sparse:     got struct sched_domain [noderef] __rcu *parent
   kernel/sched/fair.c:11906:44: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct sched_domain *sd_parent @@     got struct sched_domain [noderef] __rcu *parent @@
   kernel/sched/fair.c:11906:44: sparse:     expected struct sched_domain *sd_parent
   kernel/sched/fair.c:11906:44: sparse:     got struct sched_domain [noderef] __rcu *parent
   kernel/sched/fair.c:12371:9: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct sched_domain *[assigned] sd @@     got struct sched_domain [noderef] __rcu *parent @@
   kernel/sched/fair.c:12371:9: sparse:     expected struct sched_domain *[assigned] sd
   kernel/sched/fair.c:12371:9: sparse:     got struct sched_domain [noderef] __rcu *parent
   kernel/sched/fair.c:6796:35: sparse: sparse: marked inline, but without a definition
   kernel/sched/fair.c: note: in included file:
   kernel/sched/sched.h:2321:26: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2321:26: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2321:26: sparse:    struct task_struct *
   kernel/sched/sched.h:2532:9: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2532:9: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2532:9: sparse:    struct task_struct *
   kernel/sched/sched.h:2321:26: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2321:26: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2321:26: sparse:    struct task_struct *
   kernel/sched/sched.h:2310:25: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2310:25: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2310:25: sparse:    struct task_struct *
   kernel/sched/sched.h:2321:26: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2321:26: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2321:26: sparse:    struct task_struct *
   kernel/sched/sched.h:2321:26: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2321:26: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2321:26: sparse:    struct task_struct *
   kernel/sched/sched.h:2321:26: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/sched/sched.h:2321:26: sparse:    struct task_struct [noderef] __rcu *
   kernel/sched/sched.h:2321:26: sparse:    struct task_struct *

vim +8997 kernel/sched/fair.c

  8984	
  8985	struct task_struct *
  8986	pick_next_task_fair(struct rq *rq, struct rq_flags *rf)
  8987	{
  8988		struct sched_entity *se;
  8989		struct task_struct *p, *prev;
  8990		int new_tasks;
  8991	
  8992	again:
  8993		/*
  8994		 * Re-read rq->donor at the top as it may have
  8995		 * changed across a rq lock drop
  8996		 */
> 8997		prev = rq->donor;
  8998		p = pick_task_fair(rq);
  8999		trace_android_rvh_replace_next_task_fair(rq, &p, prev);
  9000	
  9001		if (!p)
  9002			goto idle;
  9003		se = &p->se;
  9004	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
