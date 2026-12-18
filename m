Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797622749;
	b=VzGsJ4Gw+r0UFf1VnLKHEkJtgntxOefT8MDxLgwMZszCcD7Mjcyid3XZ/L6iraB86NHW
	 8l+7zrXa/vkzoNA4Yetm7GuOtQbh/wUJg4eBojK22j/cm81OB9nmnwj50YuqOjRSTNPZ+
	 zuahyrCDxq2I4VnBbse6TmC1iUseFniuiYxe4gaVDUDnkFbd9tB8eaFbnvwc/la4MOG4O
	 OM7mcd+myYREq7kOMDnnfX+e3zOdBj1s9G/+SRwpA6i+NPsAVIIxaIdTNgnGPRGMb+xoc
	 EJ/ySYkZRQCO3QkG8vXOX8uRXesRIXoTY9+bu03Es9KeL1r0/facXvNQmcWJfvTp0CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622749;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=grw2GxSzbG4lUgtQU5rIm81/U7ELjGN2ktrbr8aRgzk=;
	b=4iIRkiGY4PV8CmG98JD6q98U8cmccrhrWzUuogWGoxAyTU0lswe8ocdpHk4eRII4+krz
	 yXb17hE9hdIbavIzzJobmXv/QSs+u8c13aBAiS+MYvLG5uCZ83FTimQHmiprRBI9zTK7L
	 N1Ika9VuSKlOKzEY8BnAHHVN60jH0gqUZfJmzZ3Ke5Kya1ML9FR63LzjLkPJmcj/+bJb9
	 bkUdD/qV1KbMjtzdwOaqPc+fWw0ph9e0ZJOoa/QZ3DUo+j16WWAagXCG6SPo2b9XvjX2i
	 td++prPzfztCxnUA1ISQDhrZgzCYg/RKSyGSwMMeDuFoS9XTQE8ITDfN4KMJ9r1y4ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Eu7JDsiQ;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64914606A32D
	for <oe-kbuild-all@lists.linux.dev>; Fri, 18 Dec 2026 19:39:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64914606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Eu7JDsiQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797622749; x=1829158749;
  h=date:from:to:cc:subject:message-id;
  bh=grw2GxSzbG4lUgtQU5rIm81/U7ELjGN2ktrbr8aRgzk=;
  b=Eu7JDsiQUzvi12HUe0eahtPXkX8plT9K9PlFeDFWCUTeERuEX+gKWf66
   Rrm7QZewaJZPOOu4+p3S8y6okYXgfHaJk6PC89wY9+QaVJUdrGyKonaih
   BGUBd9KYv/8T2ii1IhzAu6ktYSvaJ8E8cizJHA89GO9u2xfXaWzUTBVVY
   ie7bSWh/3D4EPt7wsnsmlgpQdDxR0tJ8in1UcLbvuD4fSR61iFVL0Whhi
   95LhZoIcsrSl5mVNC8b/zgjme7N/yuVGIwsjmJXg1WNbHH6xZ3vcwpE7V
   B9eSke8QMPrR9R93VE3qhzNJ6jKQakqa3qwagOakD/UvWxUcjxL3A5pcm
   A==;
X-CSE-ConnectionGUID: LHF81xX/Qp66CTMrQm2Azw==
X-CSE-MsgGUID: TS99PE8SRiqwkMQfNBQojQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6676062"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6676062"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 11:39:08 -0800
X-CSE-ConnectionGUID: rWnzRxoeSDOql9ZsQqXT/g==
X-CSE-MsgGUID: e2/o9UgIQ9m7s+6Y4YSz8g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18389060"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 18 Dec 2026 11:39:06 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xednD-000000004gX-2kPy;
	Fri, 18 Dec 2026 19:39:03 +0000
Date: Fri, 18 Dec 2026 20:38:57 +0100
From: kernel test robot <lkp@intel.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [axboe:io_uring-waitid-ms 2/22]
 include/linux/sched/signal.h:767:1: warning: spinlock 'sig->wait_lock' is not
 held on every path through here
Message-ID: <20261218203217.OLkboQ5X-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux.git io_uring-waitid-ms
head:   2d2b913dc38d0a4a346d1e3d9ad0493240c50a78
commit: 05f9cb379f5185d1390b337c7c70c0ef84c0792f [2/22] signal: add signal->wait_lock
config: powerpc-randconfig-2200-20261218 (https://download.01.org/0day-ci/archive/20261218/20261218203217.OLkboQ5X-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 16105a325d310780517beb33f5376a812e6c4bc2)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218203217.OLkboQ5X-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261218203217.OLkboQ5X-lkp@intel.com/

All warnings (new ones prefixed by >>):

   In file included from kernel/kcsan/selftest.c:21:
   In file included from kernel/kcsan/encoding.h:13:
   In file included from include/linux/mm.h:36:
   In file included from include/linux/rcuwait.h:6:
>> include/linux/sched/signal.h:767:1: warning: spinlock 'sig->wait_lock' is not held on every path through here [-Wthread-safety-analysis]
     767 | }
         | ^
   include/linux/sched/signal.h:765:2: note: spinlock acquired here
     765 |         spin_lock_nested(&sig->wait_lock, wl->nr);
         |         ^
   include/linux/spinlock.h:365:35: note: expanded from macro 'spin_lock_nested'
     365 |         __release(spinlock_check(lock)); __acquire(lock);       \
         |                                          ^
   include/linux/compiler-context-analysis.h:375:23: note: expanded from macro '__acquire'
     375 | #define __acquire(x)            __acquire_ctx_lock(x)
         |                                 ^
   In file included from kernel/kcsan/selftest.c:21:
   In file included from kernel/kcsan/encoding.h:13:
   In file included from include/linux/mm.h:36:
   In file included from include/linux/rcuwait.h:6:
>> include/linux/sched/signal.h:779:3: warning: releasing spinlock 'wl->sig[#undefined]->wait_lock' that was not held [-Wthread-safety-analysis]
     779 |                 spin_unlock(&wl->sig[--wl->nr]->wait_lock);
         |                 ^
   2 warnings generated.


vim +767 include/linux/sched/signal.h

   754	
   755	static inline void wait_lock_sig(struct wait_locks *wl,
   756					 struct signal_struct *sig)
   757	{
   758		unsigned int i;
   759	
   760		for (i = 0; i < wl->nr; i++)
   761			if (wl->sig[i] == sig)
   762				return;
   763		if (WARN_ON_ONCE(wl->nr == ARRAY_SIZE(wl->sig)))
   764			return;
   765		spin_lock_nested(&sig->wait_lock, wl->nr);
   766		wl->sig[wl->nr++] = sig;
 > 767	}
   768	
   769	static inline void wait_lock_task(struct wait_locks *wl, struct task_struct *p)
   770	{
   771		wait_lock_sig(wl, p->real_parent->signal);
   772		wait_lock_sig(wl, p->parent->signal);
   773	}
   774	
   775	/* drop all but the first @nr */
   776	static inline void wait_unlock_to(struct wait_locks *wl, unsigned int nr)
   777	{
   778		while (wl->nr > nr)
 > 779			spin_unlock(&wl->sig[--wl->nr]->wait_lock);
   780	}
   781	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
