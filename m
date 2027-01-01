Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798784678;
	b=U8f/dTsokoL5U9dq0ofMuYlIoKad1L50bR/92AkjmgLT7iv7gXxJ9SHGTiOQDzLQ7rsx
	 YifUMcI/Lhyz/+8MRD3QngZxelBVoO5lxg0GOE4xU352szjJ8phy5zlTOapOI5+dFdaZZ
	 yCMC+eSBsCcv+A1uEABFpCGFaBvsLzmayV4HEn8K8ZOBP0Ru2pMqzN4Xn3cD2AFRLyi1t
	 VXVGYiVB+q3RTLYz8zfNPXlx+1Hg88B7DRAB5LVXlgOMvSCbSNAh1qZ48KobisSogiKiB
	 KhQo7c+H/jiLPxmd5vvH20llCuqB+m7PWUttbZREed8WR5eM1zqRi0xAO1xcu2uDuxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798784678;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=rUgKzvxkFgJ2dajG+GmnjjxtKA+x4B/wre6BxDgoaeE=;
	b=Sa66kwEg4XHShCHoCmBleycsHnAlXIFIrr8x9VVnRIxq5lD2aGCUYKYyUOetTyZW8ydw
	 FeKUEV5NubuVqKoMIGTLK4Rw5ZL9MfNbqfiQXpHxmxrC77JtMTMOGn1Dmr8bQNICVKuL2
	 yfX12yHit8SIzFuzW1bEyQ4VhKQj3Gg60lDEUVd7HrDOc0khHukiyg2NVVZF0L0L0Sze4
	 sdy4VPJoqAL9jud25ztVgTR/E4HcTh2fEldPTQgYM1AZ03gvm8wmAaY9oXd/ra32VzuZH
	 CUgiXgjosIYKWVEJ1si3xo1ZM5AnYko46xhGN41YeORPz43mWhoigbhUTunP59UjcPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Fu9q+4hD;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED0A2606A31F
	for <oe-kbuild-all@lists.linux.dev>; Fri,  1 Jan 2027 06:24:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED0A2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Fu9q+4hD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798784678; x=1830320678;
  h=date:from:to:cc:subject:message-id;
  bh=rUgKzvxkFgJ2dajG+GmnjjxtKA+x4B/wre6BxDgoaeE=;
  b=Fu9q+4hDnxbpGKCiIiQRZ+GhZCl0b8uuA9e6ud8H4mNauNLk12iyyLaS
   NDG/pvSepRzGSrZ6Gfap6NyIacCWDl9BZ7DR04U6v2QyG4XAeK4nV+Yrm
   t8s+FRQm+U1ZoP5aiABX0xUybMOeIw/DQmqhP7KPk4sBTmNLFnFyctS37
   hSxHCyA1MS62qxbPsvMQv6VIOJ76sxwY9r7np5LXSErSgxtfF6UZ9KNgE
   bNZwerZA5uVE2Mxc3P/CBF6g5+H7T6j1QtLkji/GVzHU7k189MvR95Dau
   xqR1J2bI7LKr0xsoEIFuRkyalsCYKv+mwds/dtEMMWhk8y3lABtujg77L
   w==;
X-CSE-ConnectionGUID: Anf7PY5uTaCcLEq4wD6dcQ==
X-CSE-MsgGUID: vHUNVbBwTPOVraM1JCixzA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7657094"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7657094"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 22:24:37 -0800
X-CSE-ConnectionGUID: XmZT00UeSgevccaW8aptQA==
X-CSE-MsgGUID: QZX6RcqqS9K4v4kghhXkfQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="22668009"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 31 Dec 2026 22:24:36 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjW41-000000000pX-2rN9;
	Fri, 01 Jan 2027 06:24:33 +0000
Date: Fri, 01 Jan 2027 07:24:22 +0100
From: kernel test robot <lkp@intel.com>
To: steven@liquorix.net
Cc: oe-kbuild-all@lists.linux.dev
Subject: [zen:7.4/prjc 26/51] kernel/sched/alt_core.c:6214:50:
 warning: passing argument 2 of 'cpumask_weight_and' makes pointer from
 integer without a cast
Message-ID: <20270101071752.mVjRCGSY-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/zen-kernel/zen-kernel 7.4/prjc
head:   6505a662fd774a42498cf79772805e51b3d10dba
commit: 0b3617583c8b0c68670ce3ffae3d65ce177c5b60 [26/51] sched/alt: Auto-detect heterogeneous CPU topology
config: nios2-randconfig-r2308-20270101 (https://download.01.org/0day-ci/archive/20270101/20270101071752.mVjRCGSY-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 11.5.0
sparse: v0.6.5-rc1-508-g28d5bf99
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270101/20270101071752.mVjRCGSY-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101071752.mVjRCGSY-lkp@intel.com/

All warnings (new ones prefixed by >>):

   kernel/sched/alt_core.c:1486:6: error: redefinition of 'set_task_cpu'
    1486 | void set_task_cpu(struct task_struct *p, unsigned int new_cpu)
         |      ^~~~~~~~~~~~
   In file included from kernel/sched/alt_core.c:15:
   include/linux/sched.h:2309:20: note: previous definition of 'set_task_cpu' with type 'void(struct task_struct *, unsigned int)'
    2309 | static inline void set_task_cpu(struct task_struct *p, unsigned int cpu)
         |                    ^~~~~~~~~~~~
   In file included from include/linux/bitmap.h:11,
                    from include/linux/cpumask.h:11,
                    from include/linux/smp.h:13,
                    from include/linux/interrupt_rc.h:18,
                    from include/linux/spinlock.h:60,
                    from include/linux/sched.h:38,
                    from kernel/sched/alt_core.c:15:
   kernel/sched/alt_core.c: In function 'sched_assign_llc_id':
   kernel/sched/alt_core.c:6148:32: error: implicit declaration of function 'cpu_coregroup_mask' [-Werror=implicit-function-declaration]
    6148 |         for_each_cpu_and(peer, cpu_coregroup_mask(cpu), active_mask) {
         |                                ^~~~~~~~~~~~~~~~~~
   include/linux/find.h:588:41: note: in definition of macro 'for_each_and_bit'
     588 |              (bit) = find_next_and_bit((addr1), (addr2), (size), (bit)), (bit) < (size);\
         |                                         ^~~~~
   include/linux/cpumask.h:419:31: note: in expansion of macro 'cpumask_bits'
     419 |         for_each_and_bit(cpu, cpumask_bits(mask1), cpumask_bits(mask2), small_cpumask_bits)
         |                               ^~~~~~~~~~~~
   kernel/sched/alt_core.c:6148:9: note: in expansion of macro 'for_each_cpu_and'
    6148 |         for_each_cpu_and(peer, cpu_coregroup_mask(cpu), active_mask) {
         |         ^~~~~~~~~~~~~~~~
   include/linux/cpumask_types.h:18:37: error: invalid type argument of '->' (have 'int')
      18 | #define cpumask_bits(maskp) ((maskp)->bits)
         |                                     ^~
   include/linux/find.h:588:41: note: in definition of macro 'for_each_and_bit'
     588 |              (bit) = find_next_and_bit((addr1), (addr2), (size), (bit)), (bit) < (size);\
         |                                         ^~~~~
   include/linux/cpumask.h:419:31: note: in expansion of macro 'cpumask_bits'
     419 |         for_each_and_bit(cpu, cpumask_bits(mask1), cpumask_bits(mask2), small_cpumask_bits)
         |                               ^~~~~~~~~~~~
   kernel/sched/alt_core.c:6148:9: note: in expansion of macro 'for_each_cpu_and'
    6148 |         for_each_cpu_and(peer, cpu_coregroup_mask(cpu), active_mask) {
         |         ^~~~~~~~~~~~~~~~
   include/linux/find.h:588:72: warning: left-hand operand of comma expression has no effect [-Wunused-value]
     588 |              (bit) = find_next_and_bit((addr1), (addr2), (size), (bit)), (bit) < (size);\
         |                                                                        ^
   include/linux/cpumask.h:419:9: note: in expansion of macro 'for_each_and_bit'
     419 |         for_each_and_bit(cpu, cpumask_bits(mask1), cpumask_bits(mask2), small_cpumask_bits)
         |         ^~~~~~~~~~~~~~~~
   kernel/sched/alt_core.c:6148:9: note: in expansion of macro 'for_each_cpu_and'
    6148 |         for_each_cpu_and(peer, cpu_coregroup_mask(cpu), active_mask) {
         |         ^~~~~~~~~~~~~~~~
   kernel/sched/alt_core.c: In function 'sched_build_topology_cpumask':
   kernel/sched/alt_core.c:6201:21: warning: passing argument 3 of 'cpumask_and' makes pointer from integer without a cast [-Wint-conversion]
    6201 |                     cpu_coregroup_mask(cpu));
         |                     ^~~~~~~~~~~~~~~~~~~~~~~
         |                     |
         |                     int
   In file included from include/linux/smp.h:13,
                    from include/linux/interrupt_rc.h:18,
                    from include/linux/spinlock.h:60,
                    from include/linux/sched.h:38,
                    from kernel/sched/alt_core.c:15:
   include/linux/cpumask.h:723:40: note: expected 'const struct cpumask *' but argument is of type 'int'
     723 |                  const struct cpumask *src2p)
         |                  ~~~~~~~~~~~~~~~~~~~~~~^~~~~
   In file included from include/linux/nodemask.h:92,
                    from include/linux/numa.h:6,
                    from include/linux/cpumask.h:15,
                    from include/linux/smp.h:13,
                    from include/linux/interrupt_rc.h:18,
                    from include/linux/spinlock.h:60,
                    from include/linux/sched.h:38,
                    from kernel/sched/alt_core.c:15:
>> kernel/sched/alt_core.c:6214:50: warning: passing argument 2 of 'cpumask_weight_and' makes pointer from integer without a cast [-Wint-conversion]
    6214 |                                                  cpu_coregroup_mask(cpu)));
         |                                                  ^~~~~~~~~~~~~~~~~~~~~~~
         |                                                  |
         |                                                  int
   include/linux/minmax.h:86:38: note: in definition of macro '__cmp_once_unique'
      86 |         ({ type ux = (x); type uy = (y); __cmp(op, ux, uy); })
         |                                      ^
   include/linux/minmax.h:169:27: note: in expansion of macro '__cmp_once'
     169 | #define max_t(type, x, y) __cmp_once(max, type, x, y)
         |                           ^~~~~~~~~~
   kernel/sched/alt_core.c:6213:17: note: in expansion of macro 'max_t'
    6213 |                 max_t(int, 1, cpumask_weight_and(active_mask,
         |                 ^~~~~
   In file included from include/linux/smp.h:13,
                    from include/linux/interrupt_rc.h:18,
                    from include/linux/spinlock.h:60,
                    from include/linux/sched.h:38,
                    from kernel/sched/alt_core.c:15:
   include/linux/cpumask.h:908:84: note: expected 'const struct cpumask *' but argument is of type 'int'
     908 | unsigned int cpumask_weight_and(const struct cpumask *srcp1, const struct cpumask *srcp2)
         |                                                              ~~~~~~~~~~~~~~~~~~~~~~^~~~~
   kernel/sched/alt_core.c: In function 'sched_topology_add_cpu':
>> kernel/sched/alt_core.c:6232:41: warning: passing argument 2 of 'cpumask_test_cpu' makes pointer from integer without a cast [-Wint-conversion]
    6232 |         if (cpumask_test_cpu(added_cpu, cpu_coregroup_mask(cpu)))
         |                                         ^~~~~~~~~~~~~~~~~~~~~~~
         |                                         |
         |                                         int
   In file included from include/linux/smp.h:13,
                    from include/linux/interrupt_rc.h:18,
                    from include/linux/spinlock.h:60,
                    from include/linux/sched.h:38,
                    from kernel/sched/alt_core.c:15:
   include/linux/cpumask.h:656:54: note: expected 'const struct cpumask *' but argument is of type 'int'
     656 | bool cpumask_test_cpu(int cpu, const struct cpumask *cpumask)
         |                                ~~~~~~~~~~~~~~~~~~~~~~^~~~~~~
   In file included from include/linux/bitmap.h:11,
                    from include/linux/cpumask.h:11,
                    from include/linux/smp.h:13,
                    from include/linux/interrupt_rc.h:18,
                    from include/linux/spinlock.h:60,
                    from include/linux/sched.h:38,
                    from kernel/sched/alt_core.c:15:
   kernel/sched/alt_core.c: In function 'sched_topology_update_llc_size':
   include/linux/cpumask_types.h:18:37: error: invalid type argument of '->' (have 'int')
      18 | #define cpumask_bits(maskp) ((maskp)->bits)
         |                                     ^~
   include/linux/find.h:588:41: note: in definition of macro 'for_each_and_bit'
     588 |              (bit) = find_next_and_bit((addr1), (addr2), (size), (bit)), (bit) < (size);\
         |                                         ^~~~~
   include/linux/cpumask.h:419:31: note: in expansion of macro 'cpumask_bits'
     419 |         for_each_and_bit(cpu, cpumask_bits(mask1), cpumask_bits(mask2), small_cpumask_bits)
         |                               ^~~~~~~~~~~~
   kernel/sched/alt_core.c:6255:9: note: in expansion of macro 'for_each_cpu_and'
    6255 |         for_each_cpu_and(cpu, cpu_coregroup_mask(changed_cpu), active_mask)
         |         ^~~~~~~~~~~~~~~~
   include/linux/find.h:588:72: warning: left-hand operand of comma expression has no effect [-Wunused-value]
     588 |              (bit) = find_next_and_bit((addr1), (addr2), (size), (bit)), (bit) < (size);\
         |                                                                        ^
   include/linux/cpumask.h:419:9: note: in expansion of macro 'for_each_and_bit'
     419 |         for_each_and_bit(cpu, cpumask_bits(mask1), cpumask_bits(mask2), small_cpumask_bits)
         |         ^~~~~~~~~~~~~~~~
   kernel/sched/alt_core.c:6255:9: note: in expansion of macro 'for_each_cpu_and'
    6255 |         for_each_cpu_and(cpu, cpu_coregroup_mask(changed_cpu), active_mask)
         |         ^~~~~~~~~~~~~~~~
   In file included from include/linux/nodemask.h:92,
                    from include/linux/numa.h:6,
                    from include/linux/cpumask.h:15,
                    from include/linux/smp.h:13,
                    from include/linux/interrupt_rc.h:18,
                    from include/linux/spinlock.h:60,
                    from include/linux/sched.h:38,
                    from kernel/sched/alt_core.c:15:
>> kernel/sched/alt_core.c:6258:58: warning: passing argument 2 of 'cpumask_weight_and' makes pointer from integer without a cast [-Wint-conversion]
    6258 |                                                          cpu_coregroup_mask(cpu)));
         |                                                          ^~~~~~~~~~~~~~~~~~~~~~~
         |                                                          |
         |                                                          int
   include/linux/minmax.h:86:38: note: in definition of macro '__cmp_once_unique'
      86 |         ({ type ux = (x); type uy = (y); __cmp(op, ux, uy); })
         |                                      ^
   include/linux/minmax.h:169:27: note: in expansion of macro '__cmp_once'
     169 | #define max_t(type, x, y) __cmp_once(max, type, x, y)
         |                           ^~~~~~~~~~
   kernel/sched/alt_core.c:6257:25: note: in expansion of macro 'max_t'
    6257 |                         max_t(int, 1, cpumask_weight_and(active_mask,
         |                         ^~~~~
   In file included from include/linux/smp.h:13,
                    from include/linux/interrupt_rc.h:18,
                    from include/linux/spinlock.h:60,
                    from include/linux/sched.h:38,
                    from kernel/sched/alt_core.c:15:
   include/linux/cpumask.h:908:84: note: expected 'const struct cpumask *' but argument is of type 'int'
     908 | unsigned int cpumask_weight_and(const struct cpumask *srcp1, const struct cpumask *srcp2)
         |                                                              ~~~~~~~~~~~~~~~~~~~~~~^~~~~
   kernel/sched/alt_core.c: In function 'sched_topology_activate_update':
>> kernel/sched/alt_core.c:6298:48: warning: passing argument 2 of 'cpumask_test_cpu' makes pointer from integer without a cast [-Wint-conversion]
    6298 |                 if (cpumask_test_cpu(incoming, cpu_coregroup_mask(cpu)))
         |                                                ^~~~~~~~~~~~~~~~~~~~~~~
         |                                                |
         |                                                int
   In file included from include/linux/smp.h:13,
                    from include/linux/interrupt_rc.h:18,
                    from include/linux/spinlock.h:60,
                    from include/linux/sched.h:38,
                    from kernel/sched/alt_core.c:15:
   include/linux/cpumask.h:656:54: note: expected 'const struct cpumask *' but argument is of type 'int'
     656 | bool cpumask_test_cpu(int cpu, const struct cpumask *cpumask)
         |                                ~~~~~~~~~~~~~~~~~~~~~~^~~~~~~
   In file included from include/linux/nodemask.h:92,
                    from include/linux/numa.h:6,
                    from include/linux/cpumask.h:15,
                    from include/linux/smp.h:13,
                    from include/linux/interrupt_rc.h:18,
                    from include/linux/spinlock.h:60,
                    from include/linux/sched.h:38,
                    from kernel/sched/alt_core.c:15:
>> kernel/sched/alt_core.c:6302:58: warning: passing argument 2 of 'cpumask_weight_and' makes pointer from integer without a cast [-Wint-conversion]
    6302 |                                                          cpu_coregroup_mask(cpu)));
         |                                                          ^~~~~~~~~~~~~~~~~~~~~~~
         |                                                          |
         |                                                          int
   include/linux/minmax.h:86:38: note: in definition of macro '__cmp_once_unique'
      86 |         ({ type ux = (x); type uy = (y); __cmp(op, ux, uy); })


vim +/cpumask_weight_and +6214 kernel/sched/alt_core.c

  6183	
  6184	static bool sched_build_topology_cpumask(int cpu,
  6185						 const struct cpumask *active_mask)
  6186	{
  6187		cpumask_t *topo = per_cpu(sched_cpu_topo_masks, cpu);
  6188		bool llc_id_merged;
  6189		int level;
  6190	
  6191		for (level = 0; level < NR_CPU_AFFINITY_LEVELS; level++)
  6192			cpumask_clear(topo + level);
  6193	
  6194	#ifdef CONFIG_SCHED_SMT
  6195		cpumask_and(topo + SCHED_CPU_AFFINITY_SMT, active_mask,
  6196			    topology_sibling_cpumask(cpu));
  6197	#endif /* CONFIG_SCHED_SMT */
  6198		cpumask_and(topo + SCHED_CPU_AFFINITY_CLUSTER, active_mask,
  6199			    topology_cluster_cpumask(cpu));
  6200		cpumask_and(topo + SCHED_CPU_AFFINITY_LLC, active_mask,
  6201			    cpu_coregroup_mask(cpu));
  6202		cpumask_and(topo + SCHED_CPU_AFFINITY_CORE, active_mask,
  6203			    topology_core_cpumask(cpu));
  6204		cpumask_copy(topo + SCHED_CPU_AFFINITY_OTHER, active_mask);
  6205	
  6206		per_cpu(sched_cpu_llc_mask, cpu) =
  6207			topo + SCHED_CPU_AFFINITY_LLC;
  6208		per_cpu(sched_cpu_topo_end_mask, cpu) =
  6209			topo + NR_CPU_AFFINITY_LEVELS;
  6210	
  6211		llc_id_merged = sched_assign_llc_id(cpu, active_mask);
  6212		per_cpu(sd_llc_size, cpu) =
  6213			max_t(int, 1, cpumask_weight_and(active_mask,
> 6214							 cpu_coregroup_mask(cpu)));
  6215		per_cpu(sched_cpu_topology_valid, cpu) = true;
  6216	
  6217		return llc_id_merged;
  6218	}
  6219	
  6220	static void sched_topology_add_cpu(int cpu, int added_cpu)
  6221	{
  6222		cpumask_t *topo = per_cpu(sched_cpu_topo_masks, cpu);
  6223	
  6224	#ifdef CONFIG_SCHED_SMT
  6225		if (cpumask_test_cpu(added_cpu, topology_sibling_cpumask(cpu)))
  6226			cpumask_set_cpu(added_cpu,
  6227					topo + SCHED_CPU_AFFINITY_SMT);
  6228	#endif
  6229		if (cpumask_test_cpu(added_cpu, topology_cluster_cpumask(cpu)))
  6230			cpumask_set_cpu(added_cpu,
  6231					topo + SCHED_CPU_AFFINITY_CLUSTER);
> 6232		if (cpumask_test_cpu(added_cpu, cpu_coregroup_mask(cpu)))
  6233			cpumask_set_cpu(added_cpu,
  6234					topo + SCHED_CPU_AFFINITY_LLC);
  6235		if (cpumask_test_cpu(added_cpu, topology_core_cpumask(cpu)))
  6236			cpumask_set_cpu(added_cpu,
  6237					topo + SCHED_CPU_AFFINITY_CORE);
  6238		cpumask_set_cpu(added_cpu, topo + SCHED_CPU_AFFINITY_OTHER);
  6239	}
  6240	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
