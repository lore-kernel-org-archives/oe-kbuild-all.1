Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333124;
	b=WS/YCKNbedfBNJInlOVZp3IVn4e2+9rOPQIph340J8MJvhZnrLk7aOZXZIvcHWD3BHuw
	 uJZylgguflNVQhSQcUjWNgY6pTYbpSIuRdG3kDWK5yGvSOtSw5sRBkN7aQjlz0k5kcKcl
	 o4OGtvj90ukypOLVM4LJPalJSHiFd8w+GsQziRKe3Yud7xwMBIr0imUn1+HgL5kjqULjc
	 WZpyJ+qoQz1lCauM4Jw0EndkTNR438l4xwEjH1sdMCGElKeVkvXwHUZxQCD4ufpRkhQTJ
	 fOll2bAFcuwST+hmouf23KRDaMnhRWRL50txrkDCHxlGSLFLriikGRmpkZ3rc1R7u6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333124;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=89T7frSmpgRucj5JVifBVgARHzZOBD0Yjo1EvjhQba0=;
	b=a4DwXFcq9MAovxitkIeQLTUD/2vbRmtOOQXFmkFYJSFOKkt0Hr2Ue+/uYBPR9nOzGNm3
	 rdGMAiKB5RQ9Ts5UdX7WrarC25MDUnaJK7Lj7+lpROiIRjB1gWEVJqMD8EXqqaVqcday5
	 ge96WNIUH/5oJIXke4jHXWCiUuQl0HW5f7puKYcRxDuqhkx1Wz9C9pPVkonGq3GVhL1x1
	 OsAHX2YHnI7WRurN6l7ZYP0Ztr+dXNfx7d4V0kVadcAAyRxVKdRl3mGpXO1jPJ9HKCG+W
	 ZPXmZnqXk5VjxmNIFWwBqEmCi8GjdPXDLLfoyBrbuSEz7kW3zoqtdLFpmT/PTpWkb8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CBM2M3Z4;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E795D606A32C
	for <oe-kbuild-all@lists.linux.dev>; Tue, 15 Dec 2026 11:12:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E795D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CBM2M3Z4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797333123; x=1828869123;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=89T7frSmpgRucj5JVifBVgARHzZOBD0Yjo1EvjhQba0=;
  b=CBM2M3Z44Iy2js6WtWR/p6SSE+CxxXHM9zlc61o6iwvrHkuNXmAMU5QQ
   3dHVfSMoTQRA520xziCYUyQV5KTZxQ1sfR7F0NtNlakcLopSHwCEIV1uf
   C0JVShrvAXKWwL3GEQxaWEBmb0COysADgGcKJjfKKrdFepXiWTwqUcc76
   u8a01h0tEetYIA2nXztLfWktYifg7DIw+kREBLscp3AVECe0gCVRa3lzI
   UMwUuGaSbxNqB+y0N2UZt12aXffNf6EaAtXdzXGBdzX9VMmdKfqMY6Bgy
   WQ/11+w6ZKa6lh9mNmudofUqlHZMc+upqNHQrlcMXc+TG2nxzJAV5cE7V
   A==;
X-CSE-ConnectionGUID: fA8waAO9Qgq+t+4iQeKgdA==
X-CSE-MsgGUID: zd3/e8CCQKe6oua71nNh1A==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6405961"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6405961"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 03:12:03 -0800
X-CSE-ConnectionGUID: JGnQWt+ZTlWk5dLD1dojaw==
X-CSE-MsgGUID: dcad6nWrQNqCj6LPz5riAw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="16919433"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa004.fm.intel.com with ESMTP; 15 Dec 2026 03:12:01 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdQRq-00000000Iql-3Ehg;
	Tue, 15 Dec 2026 11:11:58 +0000
Date: Tue, 15 Dec 2026 19:11:51 +0800
From: kernel test robot <lkp@intel.com>
To: "Thomas =?utf-8?Q?Wei=C3=9Fschuh?= (Schneider Electric)" <thomas.weissschuh@linutronix.de>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [thomas-weissschuh:b4/auxclock-nanosleep 45/46]
 kernel/time/timekeeping.c:2391:55: error: 'TK_AUX_MONO_CONV_REFRESH_PERIOD'
 undeclared
Message-ID: <20261215190556.TMr8gfNe-lkp@intel.com>
User-Agent: s-nail v14.9.25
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

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/thomas.weissschuh/linux.git b4/auxclock-nanosleep
head:   72cac890598ac7e944948d2244156d0297be3f6f
commit: 2ac1fe685f38a33488ffa9662ddca03ebac0fed4 [45/46] nohz
config: nios2-allnoconfig (https://download.01.org/0day-ci/archive/20261215/20261215190556.TMr8gfNe-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 11.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215190556.TMr8gfNe-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261215190556.TMr8gfNe-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from include/linux/nodemask.h:92,
                    from include/linux/numa.h:6,
                    from include/linux/cpumask.h:15,
                    from include/linux/smp.h:13,
                    from include/linux/interrupt_rc.h:18,
                    from include/linux/spinlock.h:60,
                    from include/linux/sched.h:38,
                    from include/linux/audit.h:12,
                    from kernel/time/timekeeping.c:6:
   kernel/time/timekeeping.c: In function 'timekeeping_max_deferment':
>> kernel/time/timekeeping.c:2391:55: error: 'TK_AUX_MONO_CONV_REFRESH_PERIOD' undeclared (first use in this function)
    2391 |                                 ret = min_t(u64, ret, TK_AUX_MONO_CONV_REFRESH_PERIOD);
         |                                                       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/minmax.h:86:38: note: in definition of macro '__cmp_once_unique'
      86 |         ({ type ux = (x); type uy = (y); __cmp(op, ux, uy); })
         |                                      ^
   include/linux/minmax.h:161:27: note: in expansion of macro '__cmp_once'
     161 | #define min_t(type, x, y) __cmp_once(min, type, x, y)
         |                           ^~~~~~~~~~
   kernel/time/timekeeping.c:2391:39: note: in expansion of macro 'min_t'
    2391 |                                 ret = min_t(u64, ret, TK_AUX_MONO_CONV_REFRESH_PERIOD);
         |                                       ^~~~~
   kernel/time/timekeeping.c:2391:55: note: each undeclared identifier is reported only once for each function it appears in
    2391 |                                 ret = min_t(u64, ret, TK_AUX_MONO_CONV_REFRESH_PERIOD);
         |                                                       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/minmax.h:86:38: note: in definition of macro '__cmp_once_unique'
      86 |         ({ type ux = (x); type uy = (y); __cmp(op, ux, uy); })
         |                                      ^
   include/linux/minmax.h:161:27: note: in expansion of macro '__cmp_once'
     161 | #define min_t(type, x, y) __cmp_once(min, type, x, y)
         |                           ^~~~~~~~~~
   kernel/time/timekeeping.c:2391:39: note: in expansion of macro 'min_t'
    2391 |                                 ret = min_t(u64, ret, TK_AUX_MONO_CONV_REFRESH_PERIOD);
         |                                       ^~~~~


vim +/TK_AUX_MONO_CONV_REFRESH_PERIOD +2391 kernel/time/timekeeping.c

  2358	
  2359	/**
  2360	 * timekeeping_max_deferment - Returns max time the clocksource can be deferred
  2361	 */
  2362	u64 timekeeping_max_deferment(void)
  2363	{
  2364		struct timekeeper *tk = &tk_core.timekeeper;
  2365		unsigned int seq;
  2366		u64 ret;
  2367	
  2368		do {
  2369			seq = read_seqcount_begin(&tk_core.seq);
  2370	
  2371			ret = tk->tkr_mono.clock->max_idle_ns;
  2372	
  2373			/*
  2374			 * Skew introduced for phase offset is intended to be
  2375			 * recalculated each second, as is the proportional
  2376			 * ntp_error drain. Ensure a tickless kernel wakes up
  2377			 * for that and does not overshoot.
  2378			 */
  2379			if (abs(tk->skew_delta) > 1 ||
  2380			    tk->ntp_err_mult < 0 || tk->ntp_err_mult > 1) {
  2381				u64 nsec_in_sec = tk->tkr_mono.xtime_nsec >>
  2382						  tk->tkr_mono.shift;
  2383				u64 remaining = NSEC_PER_SEC - min_t(u64, nsec_in_sec,
  2384								     NSEC_PER_SEC);
  2385	
  2386				ret = min_t(u64, ret, max_t(u64, remaining, TICK_NSEC));
  2387			}
  2388	
  2389			if (IS_ENABLED(CONFIG_POSIX_AUX_CLOCKS)) {
  2390				if (!bitmap_empty(tk_offsets.conv_aux_valid, MAX_AUX_CLOCKS))
> 2391					ret = min_t(u64, ret, TK_AUX_MONO_CONV_REFRESH_PERIOD);
  2392			}
  2393	
  2394		} while (read_seqcount_retry(&tk_core.seq, seq));
  2395	
  2396		return ret;
  2397	}
  2398	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
