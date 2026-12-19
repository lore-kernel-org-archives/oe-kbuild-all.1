Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797652879;
	b=OQt6Y7T2/NZKH6Lw+RxcTGNbkYRdRqcdhZvXKtjvqb9t/TWDQG2tbAUDZnMIT4ecmLTm
	 QBA7zF+wXp7GXKZkPpTCXzRsaq4sC9mdOHQUUEbxkh9ndXXOfDjY9N0okZDX3E/+fCUmG
	 0zB9o89Tla7trS+RAWD0QjWDzUr2me/fOT+u4X/fXc6GEA9UJ1bs2yIEftYvtIZKWwmXF
	 o8QCRAoFkrj8nwTuNUMWc7huvxGBEJqfWisOjnPPDwY0Rd/QgEGn9+gXtACPbduiIarEd
	 TTa55RwIPn6pcSI5xF9TaxCFyJboTVQfKpZOvUDiUq23zPRoT5vuKCnHhALPlro1aRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797652879;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=0yAldRvsryAOn8ZgNyvUa/HRDqQrfApi0fESvRFm6EE=;
	b=Cr4PlITyDFH8bfWB5UUdlI5wwxpJNVouTA9/upCaXSAvXp37rrDfrpdYQ8F07Hyp2dZH
	 FtAPBexJ1HF7kX07ug356ve2QLHrwIaXcWhsvjzXWqUr61I7n3nKiJP6NRPHXQi8hAe1u
	 aSoW17tJPSxSBb/Jfkzvc1kGbKAzzZoxsF9kbWIttPxbEtlgiemlSrfVi/YlJdJ9ciMj/
	 pHzUq4QSwQ5Qjm5Ues6LUrETY4UgSIugWqn7SVfjTxDBbHjIAKazMjk9LA1VygGUdb8+s
	 XYsgFQwTm/XIMaaEn+EGLXKv20V628+3+gqr7PFRW1BmBs2Hdz9rr9XawuE6EGsrmAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KrTa2L7P;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9ADE606A32D
	for <oe-kbuild-all@lists.linux.dev>; Sat, 19 Dec 2026 04:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9ADE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KrTa2L7P
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797652878; x=1829188878;
  h=date:from:to:cc:subject:message-id;
  bh=0yAldRvsryAOn8ZgNyvUa/HRDqQrfApi0fESvRFm6EE=;
  b=KrTa2L7PoXHkPYZP170HpFQUXux8pRWnGpZIQJR5r7JtwjdsHJ47+hTz
   dHWxCI2/sk/MYEyCopmuMAOI0YjO8VupNlHS1sTmq+QpQy31RkiVQMk6E
   kIBHiU7vyo/hy8KeJv7lUsVnGirDpq63pxaXRL1SAS6fZ6zqszpD3TFmb
   zGq8EqP7x8+3raWOZDf8WM/m0KH/PnoYbqFc7HnaXWST7zPAEL1m7LJge
   i5kBgqBXEPLWP5Bx9/6Q3pOip+3GmPwyL+dlrNK7+daXCCTRMsacv4/2g
   D4/gq91TrRTdi/mKnsKBCDBVOWGGDMfECJ7F6ckLNuIfnrdeFudyYCeCE
   w==;
X-CSE-ConnectionGUID: mXdjWKsqRmKlu1GQuFvc5g==
X-CSE-MsgGUID: HqIAuzVtTlq9VkJCkIxQrg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6759194"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6759194"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 20:01:18 -0800
X-CSE-ConnectionGUID: f5XGWiuPQU2j5yVWFqehBQ==
X-CSE-MsgGUID: 8DuJqM+ESS6qN5VNzMliaQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="18199666"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 18 Dec 2026 20:01:16 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeldB-000000004qL-3dVE;
	Sat, 19 Dec 2026 04:01:13 +0000
Date: Sat, 19 Dec 2026 05:00:21 +0100
From: kernel test robot <lkp@intel.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [axboe:io_uring-waitid-ms 9/22]
 include/linux/sched/signal.h:771:28: sparse: sparse: dereference of noderef
 expression
Message-ID: <20261219045929.7lFnAMWe-lkp@intel.com>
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
commit: ef1a24d567745086d752ac15a0a00695aa9b5d01 [9/22] exec: take ->wait_lock to switch the thread group leader
config: m68k-randconfig-r2301-20261219 (https://download.01.org/0day-ci/archive/20261219/20261219045929.7lFnAMWe-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 8.5.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261219/20261219045929.7lFnAMWe-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261219045929.7lFnAMWe-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   fs/exec.c:323:31: sparse: sparse: incorrect type in return expression (different address spaces) @@     expected char const [noderef] __user * @@     got void * @@
   fs/exec.c:323:31: sparse:     expected char const [noderef] __user *
   fs/exec.c:323:31: sparse:     got void *
   fs/exec.c:926:48: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct sighand_struct *oldsighand @@     got struct sighand_struct [noderef] __rcu *sighand @@
   fs/exec.c:926:48: sparse:     expected struct sighand_struct *oldsighand
   fs/exec.c:926:48: sparse:     got struct sighand_struct [noderef] __rcu *sighand
   fs/exec.c:1035:56: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected struct task_struct *parent @@     got struct task_struct [noderef] __rcu *parent @@
   fs/exec.c:1035:56: sparse:     expected struct task_struct *parent
   fs/exec.c:1035:56: sparse:     got struct task_struct [noderef] __rcu *parent
   fs/exec.c:1071:47: sparse: sparse: incorrect type in initializer (different address spaces) @@     expected struct sighand_struct *oldsighand @@     got struct sighand_struct [noderef] __rcu *sighand @@
   fs/exec.c:1071:47: sparse:     expected struct sighand_struct *oldsighand
   fs/exec.c:1071:47: sparse:     got struct sighand_struct [noderef] __rcu *sighand
   fs/exec.c:1804:70: sparse: sparse: incorrect type in argument 1 (different address spaces) @@     expected struct task_struct *tsk @@     got struct task_struct [noderef] __rcu *parent @@
   fs/exec.c:1804:70: sparse:     expected struct task_struct *tsk
   fs/exec.c:1804:70: sparse:     got struct task_struct [noderef] __rcu *parent
   fs/exec.c: note: in included file (through include/linux/rcuwait.h, include/linux/percpu-rwsem.h, include/linux/fs/super_types.h, include/linux/fs/super.h, ...):
>> include/linux/sched/signal.h:771:28: sparse: sparse: dereference of noderef expression
>> include/linux/sched/signal.h:771:28: sparse: sparse: dereference of noderef expression
   include/linux/sched/signal.h:772:28: sparse: sparse: dereference of noderef expression
   include/linux/sched/signal.h:772:28: sparse: sparse: dereference of noderef expression
>> include/linux/sched/signal.h:771:28: sparse: sparse: dereference of noderef expression
>> include/linux/sched/signal.h:771:28: sparse: sparse: dereference of noderef expression
   include/linux/sched/signal.h:772:28: sparse: sparse: dereference of noderef expression
   include/linux/sched/signal.h:772:28: sparse: sparse: dereference of noderef expression

vim +771 include/linux/sched/signal.h

05f9cb379f5185 Jens Axboe 2026-12-17  768  
05f9cb379f5185 Jens Axboe 2026-12-17  769  static inline void wait_lock_task(struct wait_locks *wl, struct task_struct *p)
05f9cb379f5185 Jens Axboe 2026-12-17  770  {
05f9cb379f5185 Jens Axboe 2026-12-17 @771  	wait_lock_sig(wl, p->real_parent->signal);
05f9cb379f5185 Jens Axboe 2026-12-17  772  	wait_lock_sig(wl, p->parent->signal);
05f9cb379f5185 Jens Axboe 2026-12-17  773  }
05f9cb379f5185 Jens Axboe 2026-12-17  774  

:::::: The code at line 771 was first introduced by commit
:::::: 05f9cb379f5185d1390b337c7c70c0ef84c0792f signal: add signal->wait_lock

:::::: TO: Jens Axboe <axboe@kernel.dk>
:::::: CC: Jens Axboe <axboe@kernel.dk>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
