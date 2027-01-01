Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798782158;
	b=pchPmdHmxZRfmEPcUtYAdS6+SKHKtSlSawEwRysDX1CnMD+ZPhddN3/nynj7QHL/nj1R
	 YfyS/s7jj96nqBxvDaHKl9qpuJUrYbLsd/FtHWPeZyH6s7zEeiSM2trdW+tBHdmbXFWG/
	 gmOXdP6Ove72fMCr9hjpkWyrL3N7fQHuY/JTL0HN95iMo3NFIvcXv4ItfKFykJ1WTHRuC
	 B+/sJiS8pe49yVVx3a6OZWlNjHb8hoQLSzR8RZ6SGCGQuvWYfPgj16yOCLzWIYhQclmx4
	 HTvF4v/JvwtSgFHqyO+5AnzEruxX9Bpdesjq6KmJWgfYXH0qtWvUbnsoSJn51c8fuWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798782158;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=sKp6t63lglaW2jWuYE5LROVt5xsnwPzi2erbua7f1eE=;
	b=IspakXRzOlioZXgj4HV30ZgktUz1haIkK7qN/x1JTKmYOfw1KLI9plx0Ve9ZZ213nLsk
	 INrCBDPNMYcjUE2j459/VqRuPrU+bCbhnCXYU3q4G6/kSOdI6PIgeb+KWwjDGnshvtNN5
	 mWEkuEU1gvqZF9dqyuP8HB5KQKpBvUC4nWT0icCUE0iz6FNgjKlkSb81u/XcM1D3uh2JR
	 aVloqRtNi03brXjQPgm0ALmbqmMPlWFDuI3uO+QOvst3iYBNXoeHap02zkjxWqrmNN5/k
	 NXY/cKsJUD2dKmzhWlX2GVZrgz6TTbwVvfFLHdRy1/8wRP1yfpOZOOGOwyA8HmRYpDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Hq7B0oNY;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F410606A31F
	for <oe-kbuild-all@lists.linux.dev>; Fri,  1 Jan 2027 05:42:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F410606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Hq7B0oNY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798782157; x=1830318157;
  h=date:from:to:cc:subject:message-id;
  bh=sKp6t63lglaW2jWuYE5LROVt5xsnwPzi2erbua7f1eE=;
  b=Hq7B0oNYiMIyoCDJCT9NB4elUgfdXBhcvFUC7m9Haru/vMOoEqzVjYUY
   86Ppz7OZC/uTJIbgRGIOuvCo3zWXBMAdPmetWW4JTIv7ymlLq8ADGjfrx
   br+fziDPuLcGGxTg+Q5+e/BWo7BiZ+vTa4VFAPlR0pqo3KL14sRjlAvNK
   m09w8T/1bnsixaXGKN6d/yUE9eBOGgTcBr3IdhYRpRz1Xb7GVz1i2UEwz
   90278LZ7KCs0yXGyguwsbI5ckNPTO5baKHPeqMu2ISioxl0QF+fmcRYRU
   whkJlUgaEMAjyJGATTSDC+5K2ldE5vTMlrKEJ4hLXxjYp90h5D9IKeTAh
   Q==;
X-CSE-ConnectionGUID: MQAPmiOxSbKsiP7FViYmEw==
X-CSE-MsgGUID: 5fkZ6gC+QRSHV0pIdXMknQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7735102"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7735102"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 21:42:37 -0800
X-CSE-ConnectionGUID: wsc9PGunSo2KUFgbgiopuQ==
X-CSE-MsgGUID: 7LE2GbAkRva6rtsh6Ej8ww==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="21068829"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 31 Dec 2026 21:42:35 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjVPN-000000000p7-1WUj;
	Fri, 01 Jan 2027 05:42:33 +0000
Date: Fri, 01 Jan 2027 06:42:25 +0100
From: kernel test robot <lkp@intel.com>
To: steven@liquorix.net
Cc: oe-kbuild-all@lists.linux.dev
Subject: [zen:7.4/prjc 681/746] kernel/sched/alt_core.c:2012:19:
 warning: stack frame size (2104) exceeds limit (2048) in 'select_task_rq'
Message-ID: <20270101063936.GSmOK5lX-lkp@intel.com>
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
commit: 43af57f0b72cbdb7c6b2f4bee4f2cb7b6b28b2d8 [681/746] sched/alt: [Sync] a5576ebce920 sched: Convert paravirt_steal to new static key APIs
config: x86_64-allmodconfig (https://download.01.org/0day-ci/archive/20270101/20270101063936.GSmOK5lX-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270101/20270101063936.GSmOK5lX-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101063936.GSmOK5lX-lkp@intel.com/

All warnings (new ones prefixed by >>):

   kernel/sched/alt_core.c:3848:14: warning: no previous prototype for function 'nr_iowait_cpu' [-Wmissing-prototypes]
    3848 | unsigned int nr_iowait_cpu(int cpu)
         |              ^
   kernel/sched/alt_core.c:3848:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
    3848 | unsigned int nr_iowait_cpu(int cpu)
         | ^
         | static 
>> kernel/sched/alt_core.c:2012:19: warning: stack frame size (2104) exceeds limit (2048) in 'select_task_rq' [-Wframe-larger-than]
    2012 | static inline int select_task_rq(struct task_struct *p)
         |                   ^
>> kernel/sched/alt_core.c:4501:20: warning: stack frame size (2224) exceeds limit (2048) in 'prio_balance' [-Wframe-larger-than]
    4501 | static inline void prio_balance(struct rq *rq, const int cpu)
         |                    ^
   3 warnings generated.


vim +/select_task_rq +2012 kernel/sched/alt_core.c

8889fa6240e51b7 Alfred Chen 2024-04-24  2011  
23e1d110b8de0cd Alfred Chen 2021-05-24 @2012  static inline int select_task_rq(struct task_struct *p)
0caf777acd1c117 Alfred Chen 2019-08-19  2013  {
5433d9215585d76 Alfred Chen 2022-12-21  2014  	cpumask_t allow_mask, mask;
0caf777acd1c117 Alfred Chen 2019-08-19  2015  
5433d9215585d76 Alfred Chen 2022-12-21  2016  	if (unlikely(!cpumask_and(&allow_mask, p->cpus_ptr, cpu_active_mask)))
0caf777acd1c117 Alfred Chen 2019-08-19  2017  		return select_fallback_rq(task_cpu(p), p);
0caf777acd1c117 Alfred Chen 2019-08-19  2018  
cbf127737fc82cb Alfred Chen 2025-08-28  2019  	if (static_call(sched_idle_select_func)(&mask, &allow_mask, sched_idle_mask)	||
92b83818ea519d9 Alfred Chen 2024-01-31  2020  	    preempt_mask_check(&mask, &allow_mask, task_sched_prio(p)))
5433d9215585d76 Alfred Chen 2022-12-21  2021  		return best_mask_cpu(task_cpu(p), &mask);
0caf777acd1c117 Alfred Chen 2019-08-19  2022  
5433d9215585d76 Alfred Chen 2022-12-21  2023  	return best_mask_cpu(task_cpu(p), &allow_mask);
0caf777acd1c117 Alfred Chen 2019-08-19  2024  }
0caf777acd1c117 Alfred Chen 2019-08-19  2025  

:::::: The code at line 2012 was first introduced by commit
:::::: 23e1d110b8de0cd49c43e8e2d6f9a1460cc51e46 sched/pds: Fix unexpected larger delta in task_sched_prio_normal()

:::::: TO: Alfred Chen <cchalpha@gmail.com>
:::::: CC: Alfred Chen <cchalpha@gmail.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
