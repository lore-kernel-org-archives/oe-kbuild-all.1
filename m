Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717448;
	b=0mFTang2tBVLfjCY3yC3pAK0oyOqHweva5fhXHoc0jsXTpgdyf873rPMX1GyDC5jryRS
	 eJD2p0kzhol8w8FyEZc/j7K0+kbDqShSD6WQrJtgcy2KBg6GWmmGvaV3Q9CELDcEzZMdX
	 7qEJd6m1n9oHhe4UP3yrUBXakmc/b0zX8+6XhL8VfyocWPwMuVCSCAn5TXj6J+NdFH07t
	 Vqw43Nb57sU0xFB0D8KpymRQ5vB4Ct0CmTvKgV77yN6Cx2L2X63+LL+4rlyMVU1oD1P6N
	 pRgnq1CC38iUTXVfsrsbMamjhuCo0LPQ9BbKmAhhJGd7tpcFDDw4L0qoJBteYS8umsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717448;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=lkHFjGazkxFN96D1PfmAT2p5OcY815yUfjxWcDlSIjo=;
	b=iMvO+BXF363nWAC/EEKcDBljsP33nf5Hwot5iWLBkBSbFvsoRVWOMiYp9YEdb5TLGans
	 J/SbnxVhpR0RS0HTdNoRGh750I5GLoTFw3CwlOQso5adZT6Tc4P9SnuJSnJ1OHqyyKIIb
	 ob6p4y6O0qeV6i6AGAByepLQyDcD1RI7OE1V2r1RRqHH9rN+HYuvpGNC9c1nk/Rn4+qCU
	 YtKrWm3i56X+DW8NSBlqmflFbXJu2ILZY7m+VSQJWT1y6UrUbtBWBqM74Ut2L+bRoJ2a1
	 EnaG3fZmEVeemFIUkT971RKzCrYVLcscKqo9oayUnZrMGdtdZLkEES2WBBDY/pVQnbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RDCBJvAS;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8B75606A31F
	for <oe-kbuild-all@lists.linux.dev>; Thu, 31 Dec 2026 11:44:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8B75606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RDCBJvAS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798717446; x=1830253446;
  h=date:from:to:cc:subject:message-id;
  bh=lkHFjGazkxFN96D1PfmAT2p5OcY815yUfjxWcDlSIjo=;
  b=RDCBJvAS9quluxP0RO55nIWSiMQrd6ratOHv9rAoiOJmzcAWWamVc/0L
   FPWes3vxIMJkb39frPBwpWTrHWx3zUGTS3qRib8xo5Qk7FGJLQ3xuUPnh
   1i/sx30NOZvIXRS7xsxTRxGnKs4GnGN/QEq3wPli+oM2CExy8quNJ4XUL
   yNobx5rcvHfJO3TXwdV1LhAPah4MGBUEEH14ZSGhBmQQzeHX4+h/WtYCq
   Wd2IVhVI1l3IMMRkWlfapnK7Lr7JRiky//omYUBjcRZrM8vkjUmDMP+p6
   6KnZmeF20+AdTcoB6qmKDW88D5W3TYsX51PXfdpnYvfJMhcKRV1ldSzPs
   Q==;
X-CSE-ConnectionGUID: FlHWqvW2T1u80RzYliKwXw==
X-CSE-MsgGUID: esWxkKiESv6vSiteptz5mQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7585704"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7585704"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 03:44:06 -0800
X-CSE-ConnectionGUID: tVX+xfi+R1W+Zw8ebZQr2A==
X-CSE-MsgGUID: a86JE5qlTEidJlh17eC34w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="20749222"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 31 Dec 2026 03:44:05 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjEZe-000000000QV-3yCC;
	Thu, 31 Dec 2026 11:44:02 +0000
Date: Thu, 31 Dec 2026 12:43:28 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android16-6.12-p3s]
 io_uring/io_uring.c:3110:51: sparse: sparse: incompatible types in comparison
 expression (different address spaces):
Message-ID: <20261231124221.dvfPUs7H-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android16-6.12-p3s
head:   3eabdc1ede08313687006ee04e29aa043b1c4bfa
commit: 48f33ec1410756957889a3642199aee065d1167f io_uring: consistently use rcu semantics with sqpoll thread
date:   1 year, 6 months ago
config: arm64-randconfig-r2305-20261231 (https://download.01.org/0day-ci/archive/20261231/20261231124221.dvfPUs7H-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 11.5.0
sparse: v0.6.5-rc1-508-g28d5bf99
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261231/20261231124221.dvfPUs7H-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231124221.dvfPUs7H-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> io_uring/io_uring.c:3110:51: sparse: sparse: incompatible types in comparison expression (different address spaces):
   io_uring/io_uring.c:3110:51: sparse:    struct task_struct [noderef] __rcu *
   io_uring/io_uring.c:3110:51: sparse:    struct task_struct *
   io_uring/io_uring.c: note: in included file (through include/linux/io_uring/cmd.h):
   include/linux/io_uring_types.h:183:37: sparse: sparse: array of flexible structures
   io_uring/io_uring.c:1903:20: sparse: sparse: invalid assignment: |=
   io_uring/io_uring.c:1903:20: sparse:    left side has type restricted io_req_flags_t
   io_uring/io_uring.c:1903:20: sparse:    right side has type unsigned int
   io_uring/io_uring.c: note: in included file (through include/linux/rculist.h, include/linux/dcache.h, include/linux/fs.h, include/uapi/linux/aio_abi.h, ...):
   include/linux/rcupdate.h:880:25: sparse: sparse: context imbalance in '__io_req_task_work_add' - unexpected unlock
   include/linux/rcupdate.h:880:25: sparse: sparse: context imbalance in 'io_req_task_work_add_remote' - unexpected unlock
   io_uring/io_uring.c:581:17: sparse: sparse: context imbalance in '__io_submit_flush_completions' - different lock contexts for basic block

vim +3110 io_uring/io_uring.c

1b00764f09b6912 fs/io_uring.c       Pavel Begunkov 2021-03-06  3076  
affa87db90108d9 io_uring/io_uring.c Pavel Begunkov 2022-06-20  3077  static __cold bool io_uring_try_cancel_requests(struct io_ring_ctx *ctx,
9936c7c2bc76a0b fs/io_uring.c       Pavel Begunkov 2021-02-04  3078  						struct task_struct *task,
3dd0c97a9e011b1 fs/io_uring.c       Pavel Begunkov 2021-05-16  3079  						bool cancel_all)
9936c7c2bc76a0b fs/io_uring.c       Pavel Begunkov 2021-02-04  3080  {
3dd0c97a9e011b1 fs/io_uring.c       Pavel Begunkov 2021-05-16  3081  	struct io_task_cancel cancel = { .task = task, .all = cancel_all, };
1b00764f09b6912 fs/io_uring.c       Pavel Begunkov 2021-03-06  3082  	struct io_uring_task *tctx = task ? task->io_uring : NULL;
affa87db90108d9 io_uring/io_uring.c Pavel Begunkov 2022-06-20  3083  	enum io_wq_cancel cret;
affa87db90108d9 io_uring/io_uring.c Pavel Begunkov 2022-06-20  3084  	bool ret = false;
9936c7c2bc76a0b fs/io_uring.c       Pavel Begunkov 2021-02-04  3085  
360cd42c4e95ff0 io_uring/io_uring.c Pavel Begunkov 2023-04-06  3086  	/* set it so io_req_local_work_add() would wake us up */
360cd42c4e95ff0 io_uring/io_uring.c Pavel Begunkov 2023-04-06  3087  	if (ctx->flags & IORING_SETUP_DEFER_TASKRUN) {
360cd42c4e95ff0 io_uring/io_uring.c Pavel Begunkov 2023-04-06  3088  		atomic_set(&ctx->cq_wait_nr, 1);
360cd42c4e95ff0 io_uring/io_uring.c Pavel Begunkov 2023-04-06  3089  		smp_mb();
360cd42c4e95ff0 io_uring/io_uring.c Pavel Begunkov 2023-04-06  3090  	}
360cd42c4e95ff0 io_uring/io_uring.c Pavel Begunkov 2023-04-06  3091  
60053be859b33f7 fs/io_uring.c       Pavel Begunkov 2022-03-21  3092  	/* failed during ring init, it couldn't have issued any requests */
60053be859b33f7 fs/io_uring.c       Pavel Begunkov 2022-03-21  3093  	if (!ctx->rings)
affa87db90108d9 io_uring/io_uring.c Pavel Begunkov 2022-06-20  3094  		return false;
9936c7c2bc76a0b fs/io_uring.c       Pavel Begunkov 2021-02-04  3095  
1b00764f09b6912 fs/io_uring.c       Pavel Begunkov 2021-03-06  3096  	if (!task) {
1b00764f09b6912 fs/io_uring.c       Pavel Begunkov 2021-03-06  3097  		ret |= io_uring_try_cancel_iowq(ctx);
1b00764f09b6912 fs/io_uring.c       Pavel Begunkov 2021-03-06  3098  	} else if (tctx && tctx->io_wq) {
1b00764f09b6912 fs/io_uring.c       Pavel Begunkov 2021-03-06  3099  		/*
1b00764f09b6912 fs/io_uring.c       Pavel Begunkov 2021-03-06  3100  		 * Cancels requests of all rings, not only @ctx, but
1b00764f09b6912 fs/io_uring.c       Pavel Begunkov 2021-03-06  3101  		 * it's fine as the task is in exit/exec.
1b00764f09b6912 fs/io_uring.c       Pavel Begunkov 2021-03-06  3102  		 */
5aa75ed5b93f086 fs/io_uring.c       Jens Axboe     2021-02-16  3103  		cret = io_wq_cancel_cb(tctx->io_wq, io_cancel_task_cb,
9936c7c2bc76a0b fs/io_uring.c       Pavel Begunkov 2021-02-04  3104  				       &cancel, true);
9936c7c2bc76a0b fs/io_uring.c       Pavel Begunkov 2021-02-04  3105  		ret |= (cret != IO_WQ_CANCEL_NOTFOUND);
9936c7c2bc76a0b fs/io_uring.c       Pavel Begunkov 2021-02-04  3106  	}
9936c7c2bc76a0b fs/io_uring.c       Pavel Begunkov 2021-02-04  3107  
9936c7c2bc76a0b fs/io_uring.c       Pavel Begunkov 2021-02-04  3108  	/* SQPOLL thread does its own polling */
3dd0c97a9e011b1 fs/io_uring.c       Pavel Begunkov 2021-05-16  3109  	if ((!(ctx->flags & IORING_SETUP_SQPOLL) && cancel_all) ||
d052d1d685f5125 fs/io_uring.c       Jens Axboe     2021-03-11 @3110  	    (ctx->sq_data && ctx->sq_data->thread == current)) {
5eef4e87eb0b2b8 fs/io_uring.c       Pavel Begunkov 2021-09-24  3111  		while (!wq_list_empty(&ctx->iopoll_list)) {
9936c7c2bc76a0b fs/io_uring.c       Pavel Begunkov 2021-02-04  3112  			io_iopoll_try_reap_events(ctx);
9936c7c2bc76a0b fs/io_uring.c       Pavel Begunkov 2021-02-04  3113  			ret = true;
fcc926bb857949d io_uring/io_uring.c Jens Axboe     2023-01-27  3114  			cond_resched();
9936c7c2bc76a0b fs/io_uring.c       Pavel Begunkov 2021-02-04  3115  		}
9936c7c2bc76a0b fs/io_uring.c       Pavel Begunkov 2021-02-04  3116  	}
9936c7c2bc76a0b fs/io_uring.c       Pavel Begunkov 2021-02-04  3117  
140102ae9a9f2f8 io_uring/io_uring.c Pavel Begunkov 2023-01-05  3118  	if ((ctx->flags & IORING_SETUP_DEFER_TASKRUN) &&
140102ae9a9f2f8 io_uring/io_uring.c Pavel Begunkov 2023-01-05  3119  	    io_allowed_defer_tw_run(ctx))
9fe3eaea4a3530c io_uring/io_uring.c Jens Axboe     2024-01-31  3120  		ret |= io_run_local_work(ctx, INT_MAX) > 0;
3dd0c97a9e011b1 fs/io_uring.c       Pavel Begunkov 2021-05-16  3121  	ret |= io_cancel_defer_files(ctx, task, cancel_all);
9ca9fb24d5febcc io_uring/io_uring.c Pavel Begunkov 2022-06-16  3122  	mutex_lock(&ctx->uring_lock);
3dd0c97a9e011b1 fs/io_uring.c       Pavel Begunkov 2021-05-16  3123  	ret |= io_poll_remove_all(ctx, task, cancel_all);
f31ecf671ddc498 io_uring/io_uring.c Jens Axboe     2023-07-10  3124  	ret |= io_waitid_remove_all(ctx, task, cancel_all);
194bb58c6090e39 io_uring/io_uring.c Jens Axboe     2023-06-08  3125  	ret |= io_futex_remove_all(ctx, task, cancel_all);
93b8cc60c37b9d1 io_uring/io_uring.c Ming Lei       2023-09-28  3126  	ret |= io_uring_try_cancel_uring_cmd(ctx, task, cancel_all);
9ca9fb24d5febcc io_uring/io_uring.c Pavel Begunkov 2022-06-16  3127  	mutex_unlock(&ctx->uring_lock);
3dd0c97a9e011b1 fs/io_uring.c       Pavel Begunkov 2021-05-16  3128  	ret |= io_kill_timeouts(ctx, task, cancel_all);
e5dc480d4ed9884 fs/io_uring.c       Pavel Begunkov 2021-06-26  3129  	if (task)
c0e0d6ba25f180a io_uring/io_uring.c Dylan Yudaken  2022-08-30  3130  		ret |= io_run_task_work() > 0;
254176234222c97 io_uring/io_uring.c Jens Axboe     2024-03-18  3131  	else
254176234222c97 io_uring/io_uring.c Jens Axboe     2024-03-18  3132  		ret |= flush_delayed_work(&ctx->fallback_work);
affa87db90108d9 io_uring/io_uring.c Pavel Begunkov 2022-06-20  3133  	return ret;
9936c7c2bc76a0b fs/io_uring.c       Pavel Begunkov 2021-02-04  3134  }
9936c7c2bc76a0b fs/io_uring.c       Pavel Begunkov 2021-02-04  3135  

:::::: The code at line 3110 was first introduced by commit
:::::: d052d1d685f5125249ab4ff887562c88ba959638 io_uring: perform IOPOLL reaping if canceler is thread itself

:::::: TO: Jens Axboe <axboe@kernel.dk>
:::::: CC: Jens Axboe <axboe@kernel.dk>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
