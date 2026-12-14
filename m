Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251839;
	b=xMHI+37Tvj9o97Rm9jG+lcbsEB93wcG9aXmfJC7zCwC1GMCqntNpJE2+VJ4VcHO/ukXw
	 F1EZw9mkZB0jDTSt7jSjiTQcZxcYAEl6bSsB6MyvCDRGzq26IFTSNG/c7TrSyyLM5r24y
	 qgBZEZi142m3z7QrpFaIQnyrBrYppnl5b9lrJVhF6qCl+UQoEY2O4uNjaYCHvJdkoYS8H
	 wv1Cbj9V1hIEnq3bBbQbVmTht4bjK2wFzOs+d2kHZoA4gcdJ480ND58aQw+UMTIWU6red
	 sHZFDMsR+tMu65qsuqqXeJdJUfI8lO2MV2QCAhAT01l31ehP1jSKQzLnCQafxrYftzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251839;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=sfAULkzieFYdt3I55OjsHOoLwv3Yn1tiuKE9fadWbxg=;
	b=Lwxyu88IG5gNDU9tsAEl7hzMRoLDM1vgUmgYbHuXKfNIIFvzOtQRoKo9pyiTUpSndkCS
	 rJX/jpZY/Ka4YqkFlbI0GGpZ3goPhO2eUwBdEfuRgBEF5bsi8xv87kSJ442IceyO/xCmK
	 7kVtGDYKmuDmqy5rQYk/q1TRvIHvFpiDnoiCQeoJMqfAxVgtHFDNgIoLYVfUf+c+dxoNq
	 ru4jW9h1zsrOSOytiTQM/X/Sp1JrDcBJMwBET+xuqWGmQfGpJ2uYK0Agw6wCWP7fNpmQV
	 UmAj4hvRcdAyw12YiCpXo+3jbhlqp36EdirUiz5wxYa1zS0E5qV5i7Ab14aV6uZ9avQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Fe1vKu5+;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0A04606A32D
	for <oe-kbuild-all@lists.linux.dev>; Mon, 14 Dec 2026 12:37:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0A04606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Fe1vKu5+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797251839; x=1828787839;
  h=date:from:to:cc:subject:message-id;
  bh=sfAULkzieFYdt3I55OjsHOoLwv3Yn1tiuKE9fadWbxg=;
  b=Fe1vKu5+vAo80NCMnXClV4kcEJlN00c7SvlGFn9HKu9LnVAPVfHXJfIj
   pdjDTTepLtbXDg6ofa+Cgo53mu++wIz7MBs40Hj5NJvBc1daAF3ifkuVU
   iGOT6+zC69gCaqlAakpdMbpp1dIDXkk3VXpw/UL5Aiwt8cmcRKXJM6e9j
   V7aObK0V/9Ccn5tqboeJvFW34AoC1DKUUrtIVELhNZzeWF7PesooTZZLI
   /QSTV7C95mA0NuM5OmETSecgx7qHhiPXdSS/PI3XNP4p+OsNV3qr2n/XQ
   OEUugQTsltEHjKwmyB0pkU8zD7ysUw7vcNNUon6p60biaWRLgV4XCP96+
   A==;
X-CSE-ConnectionGUID: Gxhzb+1BQhC3L9Oacm3amA==
X-CSE-MsgGUID: koKGT82uQcCHv/5Vmjg0RQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6193986"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6193986"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 04:37:06 -0800
X-CSE-ConnectionGUID: oeIxMOtLTp+88R7XUmW0Rw==
X-CSE-MsgGUID: aXTspvi7T+umJDy7GFTN+g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="18352700"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 14 Dec 2026 04:37:04 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xd5Ic-000000002sT-350Q;
	Mon, 14 Dec 2026 12:37:02 +0000
Date: Mon, 14 Dec 2026 13:37:01 +0100
From: kernel test robot <lkp@intel.com>
To: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [srivatsabhat:prototype/cascaded-cpu-bring-up 20/30]
 kernel/smpboot.c:223:41: error: call to undeclared function 'task_pid_nr';
 ISO C99 and later do not support implicit function declarations
Message-ID: <20261214133206.6178Cdk4-lkp@intel.com>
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
config: powerpc-allyesconfig (https://download.01.org/0day-ci/archive/20261214/20261214133206.6178Cdk4-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 2026b46b7de9262c76a75cc97c8daf3af7bc261e)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261214/20261214133206.6178Cdk4-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261214133206.6178Cdk4-lkp@intel.com/

All errors (new ones prefixed by >>):

>> kernel/smpboot.c:223:41: error: call to undeclared function 'task_pid_nr'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     223 |         boot_kthread_mark(key, BKT_PARK_BEGIN, task_pid_nr(tsk), 0);
         |                                                ^
   1 error generated.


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
