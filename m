Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797648502;
	b=OD26z8fhacqoH1O4+dQ5hXntrnBUPhghZX/SOJ7KFko42F4c5Vaao20Ln5g/Tj/5QI09
	 6OzLgXCH134bqzLs+0w3MIP6kVaCk0CuZICE0PaE9YKb0tyf0qQlVW/5wDIjXQFyqSIkO
	 hVP0ebpAcpHH4e5zOmjJtsdsjhfFePlfvIdNZrk8CXW0CkKGMkOZoIre87imPWZXYGU1a
	 4ybNUa7ygR8IMQXTiJzl8+0EqrYb6CzTQuLKeJ4Fas+h/SE3m0hFbjYCOIrUfaWwwsHRb
	 GsOg5ovyOQTqmAU66kJQdEITg+zyc1TXCg+O8eeb503/Hd4Yk3U6hRcy46EtnT9KfQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797648502;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=uCL/ZIVAc61AC4fr/3y13V4MZarMOMhlprOJhYuW4nw=;
	b=iU7IIz5vyA+29bZ2rx6b7nVWbkvubUyXTFahr90Rk5rPwNYSE30LwQjs39EJxtv27N4D
	 k6IltcrA6Z0FWhiP5X1ycJS2cxC8cevA2x7DRFxdN6r1cH1aii1Y+BJx87pOEVi4kBkS8
	 PsROzxf5OR29/G9domKaTBl2Pe4LgLP1poZAZKPaLx/9Kfx/17N4MYhpzErUv9JmtkyP+
	 mS+2URTYb7WHdmLjEKwRuIHxXNnhKXQiFoEpxB6B3gJT+Z4dX70xo4xe/Rozqu0JwIJR9
	 jnqqdqfeasTdxvlHPHivh8SXARTDMCdT33crPqTpd+BaZ+YLi3xl/q8JkclUvvl1bIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="i/yE6klX";
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95311606A32F
	for <oe-kbuild-all@lists.linux.dev>; Sat, 19 Dec 2026 02:48:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95311606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i/yE6klX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797648501; x=1829184501;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=uCL/ZIVAc61AC4fr/3y13V4MZarMOMhlprOJhYuW4nw=;
  b=i/yE6klXKnO2hR6cfFTUCkW8KAFrkLs30S1EueXsJOSViml7evpS0m8V
   z2Uvjr57wVUwZ49ywF3g4fztqdnYRt/CE7IoK3n3O6j7mlprGTo8lfKpX
   iIcNqU9ijS3sFVusuZFsoWscebaLZd9fqHdqyCUtreSgQOh5nYDUhtsLp
   dHxjxslnR/DRLICFJl1T+2F19SHb8uBg3FSCHKM9PVCe4dOZMNN0Z1z2q
   c8pw6xJIPcWc99fw67jCSLTvTNGulxL5HpkYveYA/N9/l/1r6jq275sWH
   uHiSKw0nBQJOhUhcEy6p3ZXSH3G1z5JvGgyEU2RlQrf8GFNvIEcwb59nK
   A==;
X-CSE-ConnectionGUID: wSE/ziaNRd2qwVLVAPgcTw==
X-CSE-MsgGUID: wdPNPiGrSrux++CWihGn5g==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6737630"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6737630"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 18:48:21 -0800
X-CSE-ConnectionGUID: ygZWdfLxQKizOkn0MyQB4g==
X-CSE-MsgGUID: V5JFXscRTO6NuO4DCsJmVQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="20147601"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 18 Dec 2026 18:48:14 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xekUW-000000004oz-2q8R;
	Sat, 19 Dec 2026 02:48:12 +0000
Date: Sat, 19 Dec 2026 03:47:58 +0100
From: kernel test robot <lkp@intel.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-kernel@vger.kernel.org, cgroups@vger.kernel.org,
	rcu@vger.kernel.org, linux-doc@vger.kernel.org
Cc: oe-kbuild-all@lists.linux.dev,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	luca abeni <luca.abeni@santannapisa.it>,
	Yuri Andriaccio <yurand2000@gmail.com>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Boqun Feng <boqun@kernel.org>, Uladzislau Rezki <urezki@gmail.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>
Subject: Re: [PATCH v9 2/6] sched: Issue a warning for sysctl
 sched_rt_runtime_us on !RT_GROUP_SCHED
Message-ID: <20261219034518.Z7yezPPw-lkp@intel.com>
References: <20261218-sched_dl-v9-2-df55d88fc581@linutronix.de>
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
In-Reply-To: <20261218-sched_dl-v9-2-df55d88fc581@linutronix.de>

Hi Sebastian,

kernel test robot noticed the following build errors:

[auto build test ERROR on 225ee624ae3a8f070d51f99429a895faa3de765c]

url:    https://github.com/intel-lab-lkp/linux/commits/Sebastian-Andrzej-Siewior/sched-Mark-RT_GROUP_SCHED-broken/20261218-191312
base:   225ee624ae3a8f070d51f99429a895faa3de765c
patch link:    https://lore.kernel.org/r/20261218-sched_dl-v9-2-df55d88fc581%40linutronix.de
patch subject: [PATCH v9 2/6] sched: Issue a warning for sysctl sched_rt_runtime_us on !RT_GROUP_SCHED
config: loongarch-randconfig-2200-20261219 (https://download.01.org/0day-ci/archive/20261219/20261219034518.Z7yezPPw-lkp@intel.com/config)
compiler: clang version 21.1.6 (https://github.com/llvm/llvm-project a832a5222e489298337fbb5876f8dcaf072c5cca)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261219/20261219034518.Z7yezPPw-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261219034518.Z7yezPPw-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from kernel/sched/build_policy.c:52:
>> kernel/sched/rt.c:2864:2: error: expected expression
    2864 |         pr_warn_once("%s", msg);
         |         ^
   include/linux/printk.h:669:2: note: expanded from macro 'pr_warn_once'
     669 |         printk_once(KERN_WARNING pr_fmt(fmt), ##__VA_ARGS__)
         |         ^
   include/linux/printk.h:650:2: note: expanded from macro 'printk_once'
     650 |         DO_ONCE_LITE(printk, fmt, ##__VA_ARGS__)
         |         ^
   include/linux/once_lite.h:11:2: note: expanded from macro 'DO_ONCE_LITE'
      11 |         DO_ONCE_LITE_IF(true, func, ##__VA_ARGS__)
         |         ^
   include/linux/once_lite.h:29:3: note: expanded from macro 'DO_ONCE_LITE_IF'
      29 |         ({                                                              \
         |          ^
   1 error generated.


vim +2864 kernel/sched/rt.c

  2856	
  2857	#ifdef CONFIG_SYSCTL
  2858	static void sched_rt_proc_warning(void)
  2859	{
  2860		const char *msg =
  2861			"sched_rt_runtime_us=-1 only disables SCHED_DEADLINE admission control.\n"
  2862			"RT throttling is done by the fair server, see /sys/kernel/debug/sched/fair_server/cpuX/{runtime,period}\n"
  2863	
> 2864		pr_warn_once("%s", msg);
  2865	}
  2866	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
