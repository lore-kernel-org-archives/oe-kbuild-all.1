Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339563;
	b=gsx5PiHD6HauNyPtubWIeYVOOyrc3cU7tFwB1fZeyReqkgx59xmvC+IEgWt4JB2VdOjd
	 CdZZOJh8V8JH476T7JihtKr6h7uUEGSoGvvlCzi78Sh/3ubbwOKRUzMxrhDdd1kbQ//ey
	 z4qtO0gSCwe603sA725guBr0IqmTfl5+IEQ/LzCkI5Lnykv8DFpQcopyAzGzrsoyl7Vup
	 b9M4jfYA8HSE3r9om+gMlxx2XXE8A00e+AULkUEZx1QvktCWCfbu7BgHdeKwn4hfw8h5D
	 5xckLFekbhEY1EJYdfzJ/vRD+BZAi+WU6PGpuS3qY7I5+snqY57+kY66KYnAYkk7akg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339563;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=YPhqBMZL/yvxH5C8ZFfeSRvZ+dM3e6dRjJfWvuF5B0A=;
	b=i/GpzH4Xg4CoW3NdQkrI3RVXWSwOroHdPyWYmiKjQ8uSVRZi36B+Z4G2XXfVmKs47C5U
	 eHCMNP/OwODiJE3nygTXqy6pz13xiJ5iUpd0U0VAOcoVMaC0k64NZQ4ImXIzBAfSKPi1A
	 4z42zqlRAiqZ0L+n9URXTHWeNjKOlMeIuLBzv3HtfjnJc0mLNwByuSCBYXiVZKuZCcfHa
	 xtS8pmY1xR6Mv70rToPg9rzWRL3LlegW2VXhOQevulWOyppFfiEMd21EmJXoAHrj48eNm
	 7glrlGZZUPYKlj9MxKAxVfmvtxKGT1Y8VGjwOzWWvpr+KGmgXsxdQTt1fLR75JfiSXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cbzkgsDp;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 337F2606A33C
	for <oe-kbuild-all@lists.linux.dev>; Tue, 15 Dec 2026 12:59:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 337F2606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cbzkgsDp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797339562; x=1828875562;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=YPhqBMZL/yvxH5C8ZFfeSRvZ+dM3e6dRjJfWvuF5B0A=;
  b=cbzkgsDpwbxobztyPAN/QSGHD2PB2in3YAVSDPzohNZZJ5q0U7NeglGH
   r9Z50xAgNQOYQanD7Wa7Q0Wzn9YwdMp1R/AqNOiE0nL43KxgVM052tuHy
   UDy5RqHQSd/impMEL3chgYOH6Lf97ZeOoJ7DLVnN2QzZytwQSktv9fv0v
   dQ55mi1GTRRMPzD6RJ/j2eGf3OQawAXJwjOv3qENSKozDaDG4Zkn+btQK
   WMO7QBaYtptYCGdZgk84djbPVi23hib3mtPSvgDSr30yU1Wi1WyiryMEy
   ndiynYkdu+i76uCl49U56gibWHlCdXCBzRPqBXidRNv4O8LCoFHZVmk5u
   g==;
X-CSE-ConnectionGUID: n+tBT0bgQmmjnEiTknqr+Q==
X-CSE-MsgGUID: NuyGkrNYRO+D+cYJJPIIuQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6411218"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6411218"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 04:59:19 -0800
X-CSE-ConnectionGUID: IwNM5MGgTl+cjasxCcfTJA==
X-CSE-MsgGUID: 3gXBlsNpRhuNV39aAUuFyA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="18649990"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa012.fm.intel.com with ESMTP; 15 Dec 2026 04:59:12 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdS7Y-00000000J2p-3Mlc;
	Tue, 15 Dec 2026 12:59:08 +0000
Date: Tue, 15 Dec 2026 20:58:20 +0800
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
Subject: Re: [PATCH v7 2/7] sched: Move DL's admission control to sysfs
Message-ID: <20261215205056.2i3ObrtC-lkp@intel.com>
References: <20261214-sched_dl-v7-2-7f8335bb9521@linutronix.de>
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
In-Reply-To: <20261214-sched_dl-v7-2-7f8335bb9521@linutronix.de>

Hi Sebastian,

kernel test robot noticed the following build errors:

[auto build test ERROR on af472be82873f9e0f184a44ec22aabb3a88c9577]

url:    https://github.com/intel-lab-lkp/linux/commits/Sebastian-Andrzej-Siewior/sched-Mark-RT_GROUP_SCHED-broken/20261214-172915
base:   af472be82873f9e0f184a44ec22aabb3a88c9577
patch link:    https://lore.kernel.org/r/20261214-sched_dl-v7-2-7f8335bb9521%40linutronix.de
patch subject: [PATCH v7 2/7] sched: Move DL's admission control to sysfs
config: csky-allnoconfig (https://download.01.org/0day-ci/archive/20261215/20261215205056.2i3ObrtC-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215205056.2i3ObrtC-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261215205056.2i3ObrtC-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from kernel/sched/build_policy.c:58:
   kernel/sched/deadline.c: In function 'sched_dl_try_boundary':
>> kernel/sched/deadline.c:4303:15: error: implicit declaration of function 'sched_rt_global_validate'; did you mean 'sched_dl_global_validate'? [-Wimplicit-function-declaration]
    4303 |         ret = sched_rt_global_validate(period_ns, runtime_ns);
         |               ^~~~~~~~~~~~~~~~~~~~~~~~
         |               sched_dl_global_validate


vim +4303 kernel/sched/deadline.c

  4270	
  4271	#define SCHED_ATTR(_name)					\
  4272		static struct kobj_attribute sched_attr_## _name =	\
  4273		__ATTR(_name, 0644, sched_attr_##_name##_show, sched_attr_##_name##_store)
  4274	
  4275	DEFINE_MUTEX(sched_dl_update_lock);
  4276	int sched_dl_try_boundary(int *period, int *runtime)
  4277	{
  4278		u64 period_ns, runtime_ns;
  4279		int ret;
  4280	
  4281		lockdep_assert_held(&sched_dl_update_lock);
  4282		if (runtime) {
  4283			if (*runtime < 0)
  4284				runtime_ns = RUNTIME_INF;
  4285			else
  4286				runtime_ns = (u64)*runtime * NSEC_PER_USEC;
  4287		} else {
  4288			runtime_ns = global_dl_runtime();
  4289		}
  4290	
  4291		if (period)
  4292			period_ns = (u64)*period * NSEC_PER_USEC;
  4293		else
  4294			period_ns = global_dl_period();
  4295	
  4296		if (runtime_ns != RUNTIME_INF) {
  4297			if (runtime_ns > period_ns || runtime_ns > MAX_BW)
  4298				return -EINVAL;
  4299		}
  4300	
  4301		sched_domains_mutex_lock();
  4302	
> 4303		ret = sched_rt_global_validate(period_ns, runtime_ns);
  4304		if (ret) {
  4305			sched_domains_mutex_unlock();
  4306			return ret;
  4307		}
  4308	
  4309		ret = sched_dl_global_validate(period_ns, runtime_ns);
  4310		if (ret) {
  4311			sched_domains_mutex_unlock();
  4312			return ret;
  4313		}
  4314	
  4315		if (period)
  4316			sysfs_dl_period = *period;
  4317		if (runtime)
  4318			sysfs_dl_runtime = *runtime;
  4319	
  4320		sched_dl_do_global();
  4321		sched_domains_mutex_unlock();
  4322		/*
  4323		 * After changing maximum available bandwidth for DEADLINE, we need to
  4324		 * recompute per root domain and per cpus variables accordingly.
  4325		 */
  4326		rebuild_sched_domains();
  4327		return 0;
  4328	}
  4329	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
