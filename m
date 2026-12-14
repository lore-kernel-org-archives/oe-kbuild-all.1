Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268452;
	b=iIcrA4FjUBrBFWBCsFa2SZ4pCJn18jAH4/iHXqKkvh0J95pnWx+ztkChy2VI3BeSMQyz
	 eSZTNEdnyCke4qNisJC5K4eYQ3zFxHDJ6Nvg5nF7S+tapsd/Rylc4tdSF27TbIHmbSlc/
	 VnbfObRmhDemyDp7Vx3iUIuaoD1GnlKB5AQd6/vD32LJ7KYbbJkjh1V+uG6GA8WWNeDpE
	 OPW3Z8BuQyXeO1WMQtl1RQ0Ocj7b234aGRhAzllHnLYxhL88+NXrmH8IZawdFkL1e33n9
	 RJ0PLYqDoh2Dtz1xOjuVr3cdb36DnWUO7oA2EZUaouvpXad6N698AHUyjojeUr5LHxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268452;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=UB7FeVoNESupWL66HnulDPcbwo2DUDFe4tzPwpnWLlw=;
	b=z/bBTowmhu8reSeRVsAVkwhAHbbaQ89ZRLudLC2jHfGB3YQrX7FEf6aSqEOTpJKe3j64
	 kox62KfNvO+5zusDit0kMBQWTxzcc4IK+838BnzeQF5qGUtmlLJB6driLjr5YS+9EgjPr
	 eMguX/I18ijHg0UB0ABrMCVkL47vxtVA7uH551lInWNQmG9BRhEHgUbpjm2Bj+waEkKZ3
	 90PgmuvM8dDtmoezqiEZWLVSFNch/GbYUt8c4qEaPeVDkDbv9FAa9wJFXVyjsulaPpY2A
	 Cln3dVI8wSjIi4NOaxG+mPrO5Q6uf7/WIXmAdkfXc+k7Kpi/jswrUBi4FJnN0Q7hnww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OjJRESMx;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D4C0606A31D
	for <oe-kbuild-all@lists.linux.dev>; Mon, 14 Dec 2026 17:14:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D4C0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OjJRESMx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797268451; x=1828804451;
  h=date:from:to:cc:subject:message-id;
  bh=UB7FeVoNESupWL66HnulDPcbwo2DUDFe4tzPwpnWLlw=;
  b=OjJRESMxzytRPy0KCpHYWUnb3kxfW9sj1ghl06/m3Q/xG+SCV1kFwUxd
   VG03EczmZwoQNyHzHWeZpKXf+jYeoGQyS2nYolgpyzraxjuhG1fOf2CNM
   E2H6sFAsR/3tye3DZQ9f7dzhNrlw8rx76myj65qwokcDvYJuDHoZeFJZP
   RInTyoAFaDTA/av/kHj8oXpYKueqJEFlnARwtAYUbIVB9/92g9SPRD7Ph
   3Owd1W9fZfkHGm1Pmm1oL5d2KU5VFMAgCDEzCk/2+1cozMm/Nm9SoPAsB
   n7YhRR//XmabwiJT9GTETUkeCp+fITVnNla4XHbtHFj0XiU9/+nB5R/R3
   g==;
X-CSE-ConnectionGUID: 8fuSOUtfTiGw3Y6FfPSeZA==
X-CSE-MsgGUID: 6Zboq9zsQMCFYIjf3L4GXA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6222608"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6222608"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 09:14:10 -0800
X-CSE-ConnectionGUID: FIKHqZvRRXGSRMxWteMNIw==
X-CSE-MsgGUID: uyiqxDC/SXucPaMWsNz8Wg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="18435101"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 14 Dec 2026 09:14:10 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xd9cl-000000002wL-1k1h;
	Mon, 14 Dec 2026 17:14:07 +0000
Date: Mon, 14 Dec 2026 18:13:54 +0100
From: kernel test robot <lkp@intel.com>
To: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [srivatsabhat:prototype/cascaded-cpu-bring-up 20/30]
 kernel/smpboot.c:223:48: error: implicit declaration of function
 'task_pid_nr'
Message-ID: <20261214181055.MHcFItId-lkp@intel.com>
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
head:   ddf7af18ae4cda41c156df50f07dc6de202823cf
commit: 1468a475089c960201ea60e6152ddb8b4c74391a [20/30] cpu/hotplug: trace the lifetime of boot-staged kthread requests
config: arc-randconfig-2200-20261214 (https://download.01.org/0day-ci/archive/20261214/20261214181055.MHcFItId-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 16.2.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261214/20261214181055.MHcFItId-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261214181055.MHcFItId-lkp@intel.com/

All errors (new ones prefixed by >>):

   kernel/smpboot.c: In function 'smpboot_alloc_thread':
>> kernel/smpboot.c:223:48: error: implicit declaration of function 'task_pid_nr' [-Wimplicit-function-declaration]
     223 |         boot_kthread_mark(key, BKT_PARK_BEGIN, task_pid_nr(tsk), 0);
         |                                                ^~~~~~~~~~~


vim +/task_pid_nr +223 kernel/smpboot.c

   197	
   198	static struct task_struct *
   199	smpboot_alloc_thread(struct smp_hotplug_thread *ht, unsigned int cpu,
   200			     const struct boot_kthread_key *key)
   201	{
   202		struct smpboot_thread_data *td;
   203		struct task_struct *tsk;
   204		int ret;
   205	
   206		td = kzalloc_node(sizeof(*td), GFP_KERNEL, cpu_to_node(cpu));
   207		if (!td)
   208			return ERR_PTR(-ENOMEM);
   209		td->cpu = cpu;
   210		td->ht = ht;
   211	
   212		tsk = boot_kthread_create_on_cpu(key, smpboot_thread_fn, td, cpu, ht->thread_comm);
   213		if (IS_ERR(tsk)) {
   214			kfree(td);
   215			return tsk;
   216		}
   217		kthread_set_per_cpu(tsk, cpu);
   218		/*
   219		 * Park the thread so that it could start right on the CPU
   220		 * when it is available.
   221		 */
   222		get_task_struct(tsk);
 > 223		boot_kthread_mark(key, BKT_PARK_BEGIN, task_pid_nr(tsk), 0);
   224		ret = kthread_park(tsk);
   225		boot_kthread_mark(key, BKT_PARK_END, task_pid_nr(tsk), ret);
   226		if (ret) {
   227			smpboot_stop_unpublished(tsk);
   228			return ERR_PTR(ret);
   229		}
   230		return tsk;
   231	}
   232	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
