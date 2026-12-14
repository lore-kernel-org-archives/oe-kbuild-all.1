Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797285075;
	b=B0SP3kVaEOOEYAEeLQ5qMdBxrrQ8n3NYKka+CGcQ79RjS7zEJqVD5ybm2fifDBaxm7LI
	 SIzO/Jy1xIGkdnA/bUDLSiXaBnqI5Ayoyd2hWwlgKebF9p8BTGFEFZB1Ju1SBp9Joloa4
	 2slK4WQhiTTVY8LabcbIh8GnsjpkNOAmPkwt7d5BDPipWnqBP4dtEpH9XfORcA/nQQ78p
	 t9cUhdEefal28ljF+holpxRp7tt7KDfhitFoI968xiNfhHRlqj2bgX4/4MkpxRJZ2UjBD
	 FMAGD10DHZZIYHxNB7SIH/5mKYyuc/t7zXl2VW2XG9CN79xlw9tOrRywBCrXpHreGzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797285075;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=KYUL5fw+8cBAvQOK90mDXjy/6sG63qdOZLAa3C578OA=;
	b=JZEFwwiZuulfJY60bYSg6peEzVYLFN5WcXxz3UO67xrLCkCls13MIY922NTuSSYYojOS
	 g4Rl5s1ftwVpARkDXfizTXa7nZ9EW6leeyDmhhhfnBWUAbLsyPHDj+kbL3NvCvr2vuDd7
	 xYrf02DW6LsRxYeanGjnvLtI4nKn5bKkw14owTxbANtRwaDEqllmGq2AZ4dM8OqfH5y+0
	 CzuU7mXaXYfN4TX5f+XuSOf156iKhyNcliKiEoXrIs0ziAEwPiBWFn70VRpWucDNohViQ
	 WiJ9fzf1EZnQ7qU2eCU8otGh8UoXim84RmQQwIo4oaGHHoDLizoQdSp+3XC6WlJDnCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cs4OO97Q;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9940606A31D
	for <oe-kbuild-all@lists.linux.dev>; Mon, 14 Dec 2026 21:51:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9940606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cs4OO97Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797285075; x=1828821075;
  h=date:from:to:cc:subject:message-id;
  bh=n4R+ND/HN5GrbTBvVZHZjmo83LWo36HFRkSnmWJFRX4=;
  b=cs4OO97QmrPR8vqd1u79UvI8tXuiHUfFFMQ6WOhD2UmQSLDuf4BIBljm
   WNTjrSw5rn7TA6B0ywHd0dUDdtlJVzX42PsTpg2kqlEvt/V06IlEDDdGp
   FAm3neO539y2Y2r/Bcx/c7pJekwdBb7G/bvd4gD6QSNVZAcJPimgP58Ai
   +HyXAkS/L9syD2cCGQg3lwi2iloqnECQN0Zw4jVpHEpz0hfkFpkQYqFE2
   FumO8pmfU+ZYh0swJx7zmIPkRDb5h0je1yY1gs8yJyYdG2sk6o+I0AkEr
   u3gXuUcKyH8hbELGRvsjzYWg4Ag/ad8cyyQi2lAzkX2YaALLgfB13ZHnW
   w==;
X-CSE-ConnectionGUID: b51O1+N9T3+QQOmqBHLCfA==
X-CSE-MsgGUID: VDGpdigmSV2wqdssOQlteg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="612181"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="612181"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 13:51:14 -0800
X-CSE-ConnectionGUID: 9PulDg4NT4mLiskU68qT2Q==
X-CSE-MsgGUID: ReZl4iLFREeNq8N1Q5MePQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="16557372"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 14 Dec 2026 13:51:13 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdDws-000000002yH-2PYR;
	Mon, 14 Dec 2026 21:51:10 +0000
Date: Mon, 14 Dec 2026 22:51:07 +0100
From: kernel test robot <lkp@intel.com>
To: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [srivatsabhat:prototype/cascaded-cpu-bring-up 22/39]
 kernel/kthread.c:287:34: sparse: sparse: incompatible types in comparison
 expression (different address spaces):
Message-ID: <20261214224053.MMGD4gM7-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/srivatsabhat/linux.git prototype/cascaded-cpu-bring-up
head:   58d6318dc97dabfb10e17eb77e04462e6dd2ff1e
commit: 6839d6d88b84405d55b523fb703738e8c6692301 [22/39] kthread: provide boot-only creators for typed per-CPU requests
config: x86_64-randconfig-r2307-20261214 (https://download.01.org/0day-ci/archive/20261214/20261214224053.MMGD4gM7-lkp@intel.com/config)
compiler: clang version 23.1.7 (https://github.com/llvm/llvm-project 6532c21545b74e8dbc62183785d397da73e2442e)
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261214/20261214224053.MMGD4gM7-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261214224053.MMGD4gM7-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> kernel/kthread.c:287:34: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/kthread.c:287:34: sparse:    struct task_struct [noderef] __rcu *
   kernel/kthread.c:287:34: sparse:    struct task_struct *
>> kernel/kthread.c:299:9: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct spinlock [usertype] *_T @@     got struct spinlock [noderef] __rcu * @@
   kernel/kthread.c:299:9: sparse:     expected struct spinlock [usertype] *_T
   kernel/kthread.c:299:9: sparse:     got struct spinlock [noderef] __rcu *
>> kernel/kthread.c:300:48: sparse: sparse: dereference of noderef expression

vim +287 kernel/kthread.c

   281	
   282	static bool boot_creator_context_ok(void)
   283	{
   284		bool same;
   285	
   286		if (!(current->flags & PF_KTHREAD) || current->mm ||
 > 287		    current->real_parent != kthreadd_task ||
   288		    current->parent != kthreadd_task || current->group_leader != current ||
   289		    current->exit_signal != SIGCHLD || current->signal->nr_threads != 1 ||
   290		    (current->signal->flags & SIGNAL_UNKILLABLE) || current->signal->autoreap ||
   291		    current->fs != kthreadd_task->fs || current->files != kthreadd_task->files ||
   292		    current->nsproxy != kthreadd_task->nsproxy ||
   293		    task_active_pid_ns(current) != &init_pid_ns ||
   294		    !(current->flags & PF_NOFREEZE) ||
   295		    (current->flags & (PF_WQ_WORKER | PF_USER_WORKER)) ||
   296		    !boot_creator_creds_ok())
   297			return false;
   298		/* Each creator is a separate SIGCHLD group leader, never CLONE_THREAD. */
 > 299		scoped_guard(spinlock_irq, &current->sighand->siglock)
 > 300			same = current->sighand->action[SIGCHLD - 1].sa.sa_handler == SIG_IGN;
   301	#ifdef CONFIG_CGROUPS
   302		scoped_guard(rcu)
   303			same = same && current->no_cgroup_migration &&
   304				task_css_set(current) == task_css_set(kthreadd_task);
   305	#endif
   306	#ifdef CONFIG_CPUSETS
   307		same = same && nodes_equal(current->mems_allowed, kthreadd_task->mems_allowed);
   308	#endif
   309	#ifdef CONFIG_NUMA
   310		/* A non-default daemon policy needs a separate inheritance audit. */
   311		same = same && !current->mempolicy && !kthreadd_task->mempolicy;
   312	#endif
   313		return same;
   314	}
   315	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
