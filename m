Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462349;
	b=HIlJo+z9HkaxkBlThQJXjNJfSCe7YaMk3ihEcWIZiPk2rrZgXq+A2q3S9sY/SGBmRZ4u
	 q48h80pnGL0UCbXDgWfva44RGgd/ftlv9NZgpAqdaD6r3ZQpchSlBbzfBY82ybqmEKTbs
	 BThaYZ1+tNvEVE3R0/ZcrLJB2TtZSEjcdxGnb5D0FlpF3XkH8CSN42H4MfvZvp1uzfd+a
	 +7I4uW6dkhDNWQrRirD+NAStdcIqYkP/e0a5u1IAj3x9MygsNiJKrFnjtwRvZGlzHyn0H
	 n7bVibiK1LZgrMOMW571z2Fffx80ZOM+fZOHtCrZFU1mnM4FZXagUUU6D4pQnu+jcjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462349;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=zcCLObP+YyLyOlDc7rKWpaG2u/OVsWzRZxXjHFY5Gm4=;
	b=VpvcSUElPueuPqc0Offdto/zPW/Y3YYJHUdA/jHwbQtvBJgLtgrJcpXQwb1Lpsj61VxT
	 6/B4ILq3yPM+C5kp8CQSOtys8RIrYSSnwfoZnIRxmt8C/ZSgWGRT0WD3R1eoKqRxTeNMs
	 GW1plPETZaxt8ihnlsHOf/kWVhhDN4y1zHCzD53cD/L05L/bEFGXG+KYdvasWMRIY9EKE
	 DQ/ekVDm8vhxVIeLQ6p39bbySZ18U4d4Yyu9jSl4NNthA6iy3D538bGqKVGRTKZ2hxMh9
	 41PcJa0EjipJbaqFfUYnKq+Xhm3dOOxoQD+Ydhb7iorrC/ospytGlZn2dnkiNyHCptQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=epvWryID;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 984E2606A6B2
	for <oe-kbuild-all@lists.linux.dev>; Mon, 28 Dec 2026 12:52:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 984E2606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=epvWryID
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798462349; x=1829998349;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=zcCLObP+YyLyOlDc7rKWpaG2u/OVsWzRZxXjHFY5Gm4=;
  b=epvWryIDynFnXcDnJsApOwfHSwM8LwVMSWCyZoxEa3qspDJXJ7jdg8Uq
   95MCBHBJsLEFlEGD96UHbw4Uy/YizrEMxKN8hkMSJS+JbCjvnIquWvSlr
   Q3gcSW7PrF96InnPdDafDos3fwO4jVcaGWI684xw+7csRrGqb6BOQZQ+X
   6z1OLb7YAW3azfEmYytlI5j5q4GqiF4woXkDxTfJj8fdkOtpByKpD6pzv
   N09G+3hMgwArbxLbyhbe3O0Zp1wYEmnR3+C2dTwlp+A1MW2SiBevIqSTS
   vd2942z8fWDdU4edSjbzeGrsFjISmJwlMpL+c4o9DYh39O3QZlIJvxWlE
   A==;
X-CSE-ConnectionGUID: 2m7EvJVvRGS1Q4Q5Xo8HmQ==
X-CSE-MsgGUID: n2jzdfgKTDeTzN3EW69WVA==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7340705"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="7340705"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 04:52:27 -0800
X-CSE-ConnectionGUID: or5g10zFSGyfWRR+dEomgg==
X-CSE-MsgGUID: 2BpyYiHURfKA/XVUcsWU+Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="18039919"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 28 Dec 2026 04:52:23 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiAD6-000000003jD-47HP;
	Mon, 28 Dec 2026 12:52:20 +0000
Date: Mon, 28 Dec 2026 13:51:53 +0100
From: kernel test robot <lkp@intel.com>
To: Qais Yousef <qyousef@layalina.io>, Ingo Molnar <mingo@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>
Cc: oe-kbuild-all@lists.linux.dev, Juri Lelli <juri.lelli@redhat.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	John Stultz <jstultz@google.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Tim Chen <tim.c.chen@linux.intel.com>,
	"Chen, Yu C" <yu.c.chen@intel.com>,
	Thomas Gleixner <tglx@kernel.org>, linux-kernel@vger.kernel.org,
	Qais Yousef <qyousef@layalina.io>
Subject: Re: [PATCH v4 04/11] sched/fair: Remove magic hardcoded margin in
 fits_capacity()
Message-ID: <20261228134421.6srpMc0q-lkp@intel.com>
References: <20261227232720.37002-5-qyousef@layalina.io>
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261227232720.37002-5-qyousef@layalina.io>

Hi Qais,

kernel test robot noticed the following build errors:

[auto build test ERROR on af472be82873f9e0f184a44ec22aabb3a88c9577]

url:    https://github.com/intel-lab-lkp/linux/commits/Qais-Yousef/sched-cpufreq-Rename-map_util_perf-to-sugov_apply_dvfs_headroom/20261228-022710
base:   af472be82873f9e0f184a44ec22aabb3a88c9577
patch link:    https://lore.kernel.org/r/20261227232720.37002-5-qyousef%40layalina.io
patch subject: [PATCH v4 04/11] sched/fair: Remove magic hardcoded margin in fits_capacity()
config: m68k-randconfig-2200-20261228 (https://download.01.org/0day-ci/archive/20261228/20261228134421.6srpMc0q-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 8.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261228/20261228134421.6srpMc0q-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261228134421.6srpMc0q-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from arch/m68k/include/asm/cmpxchg.h:6,
                    from arch/m68k/include/asm/atomic.h:7,
                    from include/linux/atomic.h:7,
                    from include/linux/cpumask.h:10,
                    from include/linux/energy_model.h:4,
                    from kernel/sched/fair.c:23:
   kernel/sched/fair.c: In function 'fits_capacity':
>> kernel/sched/fair.c:118:58: error: implicit declaration of function 'get_actual_cpu_capacity'; did you mean 'em_adjust_cpu_capacity'? [-Werror=implicit-function-declaration]
     return util < min(cpu_rq(cpu)->fits_capacity_threshold, get_actual_cpu_capacity(cpu));
                                                             ^~~~~~~~~~~~~~~~~~~~~~~
   include/linux/minmax.h:92:28: note: in definition of macro '__careful_cmp_once'
     auto ux = (x); auto uy = (y);   \
                               ^
   include/linux/minmax.h:105:19: note: in expansion of macro '__careful_cmp'
    #define min(x, y) __careful_cmp(min, x, y)
                      ^~~~~~~~~~~~~
   kernel/sched/fair.c:118:16: note: in expansion of macro 'min'
     return util < min(cpu_rq(cpu)->fits_capacity_threshold, get_actual_cpu_capacity(cpu));
                   ^~~
   kernel/sched/fair.c: At top level:
>> kernel/sched/fair.c:6244:29: error: conflicting types for 'get_actual_cpu_capacity'
    static inline unsigned long get_actual_cpu_capacity(int cpu)
                                ^~~~~~~~~~~~~~~~~~~~~~~
   In file included from arch/m68k/include/asm/cmpxchg.h:6,
                    from arch/m68k/include/asm/atomic.h:7,
                    from include/linux/atomic.h:7,
                    from include/linux/cpumask.h:10,
                    from include/linux/energy_model.h:4,
                    from kernel/sched/fair.c:23:
   kernel/sched/fair.c:118:58: note: previous implicit declaration of 'get_actual_cpu_capacity' was here
     return util < min(cpu_rq(cpu)->fits_capacity_threshold, get_actual_cpu_capacity(cpu));
                                                             ^~~~~~~~~~~~~~~~~~~~~~~
   include/linux/minmax.h:92:28: note: in definition of macro '__careful_cmp_once'
     auto ux = (x); auto uy = (y);   \
                               ^
   include/linux/minmax.h:105:19: note: in expansion of macro '__careful_cmp'
    #define min(x, y) __careful_cmp(min, x, y)
                      ^~~~~~~~~~~~~
   kernel/sched/fair.c:118:16: note: in expansion of macro 'min'
     return util < min(cpu_rq(cpu)->fits_capacity_threshold, get_actual_cpu_capacity(cpu));
                   ^~~
   cc1: some warnings being treated as errors


vim +118 kernel/sched/fair.c

   106	
   107	/*
   108	 * fits_capacity() must ensure that a task will not be 'stuck' on a CPU with
   109	 * lower capacity for too long. This threshold is the util value at which if
   110	 * a task becomes always busy it could miss misfit migration load balance
   111	 * event. So we consider a task is misfit before it reaches this point.
   112	 *
   113	 * If there's a pressure on this cpu as returned by get_actual_cpu_capacity(),
   114	 * then use it as-is without threshold as this is a moving target.
   115	 */
   116	static inline bool fits_capacity(unsigned long util, int cpu)
   117	{
 > 118		return util < min(cpu_rq(cpu)->fits_capacity_threshold, get_actual_cpu_capacity(cpu));
   119	}
   120	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
