Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818227;
	b=UUcrlb2w5B8xeNUhFGDiq4Z/JwHnH+jzaHxgOn1PH+J+kOMgkRYumhBGnJOI3kRwse78
	 PGOw4ZZbiT3Gregt1LYohPxWQ4eQSx/Dc5QaQgLqOvaKrhSFzmq0C6/9YmBDN0yAYxcJs
	 v6TD3zonruLDFMy4iAxWFk2UJsB+0OnmH2W4GwG9XyyEvCzbs/XJmvLMNXdhlT05oWrS4
	 rA5767/VvFQcOgll/JkgW497llRWXlYl+35BrC8tObgzyjHI2WU0O7tibCz9/o8S/BXVp
	 BML3K4c9UY0P3uEO2j4kpD4AWDp3Z0lD8m9Z3kRy4NSmPIneCHhr138JwxvvhHUQb6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818227;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=nDpJ8aiI71ylGTlTxBGprTfg1TgVlb5UEZDPw/9R5pc=;
	b=wMIhQtWTIbc0sxlRj9XtouPF21GYPiaD4tv868qEuqymb3AOmdxBnhCzUQ2Hl/WzkH1h
	 8MnoJVLggkv0T+GxpusE84iV2+fXs6ljvJXCt5qrRqQZ2A5FB36ZCO1s+FR+2kaJOaplJ
	 oMDwP3dFobT0QbE1QF8AhrUXPMruwwEM0e+KsxALZPk+O/xPvROiCXnxaG3Tv3UsCIedC
	 J8u+ek3OFGHpTGQCHz0Ozs6AWvWh9Ij3bYw8yxx9NleX6X7yTBVfulPOYoUGKrONSU/y5
	 4qEDFEIRljRM2qkGEA3VrhCMhQZ0cdfxQ844UyVa0HlZr8QLl7a93I5YIgVBDVzQUcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=aEg6P3A+;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FC72606A683
	for <oe-kbuild-all@lists.linux.dev>; Fri,  1 Jan 2027 15:43:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FC72606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=aEg6P3A+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=nDpJ8aiI71ylGTlTxBGprTfg1TgVlb5UEZDPw/9R5pc=;
  b=aEg6P3A+Z31/QKsga2yyXOylNU12Yprx7Yw79b4DQPO5cpgIzXal1IIK
   sZfOSzpT8xADPi9KgnlfwjSZLPoy082829cW46lPyQkpQzK5GpwOQzRNW
   gARF4bXg+F3eAt329Wxt+vHdP0sje8ONmnYsY5szqeNgtGYHej7+Hl+IN
   o=;
X-CSE-ConnectionGUID: 0OPNMWwhTdq107TvUndyig==
X-CSE-MsgGUID: vnToMLYlQjO3sJsoJos7Lg==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,140,1794870000"; 
   d="scan'208";a="166835218"
Received: from 88-188-149-159.subs.proxad.net (HELO hadrien.home) ([88.188.149.159])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 16:43:37 +0100
Date: Fri, 1 Jan 2027 16:43:36 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Yu Kuai <yukuai@fnnas.com>
cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org, 
    Jens Axboe <axboe@kernel.dk>, Ming Lei <ming.lei@redhat.com>, 
    Nilay Shroff <nilay@linux.ibm.com>, Hannes Reinecke <hare@suse.de>
Subject: block/blk-mq-debugfs.c:767:1-20: blk_mq_debugfs_register_rq_qos()
 asserts &q->debugfs_mutex is held but lacks __must_hold(&q->debugfs_mutex)
 or __must_hold_shared(&q->debugfs_mutex); check prototype (fwd)
Message-ID: <eea21225-f6d8-9268-141f-731db3dd2243@inria.fr>
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

Using __must_hold allows clang to check callers.

julia

---------- Forwarded message ----------
Date: Fri, 01 Jan 2027 15:51:23 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: block/blk-mq-debugfs.c:767:1-20: blk_mq_debugfs_register_rq_qos()
    asserts &q->debugfs_mutex is held but lacks __must_hold(&q->debugfs_mutex)
    or __must_hold_shared(&q->debugfs_mutex); check prototype

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Yu Kuai <yukuai@fnnas.com>
CC: Jens Axboe <axboe@kernel.dk>
CC: Ming Lei <ming.lei@redhat.com>
CC: Nilay Shroff <nilay@linux.ibm.com>
CC: Hannes Reinecke <hare@suse.de>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   4282ca8931bb8199f569bb2bb46752b22b6b31f4
commit: 3f0bea9f3b9e7d9bdc3794103575168ef007d309 blk-mq-debugfs: factor out a helper to register debugfs for all rq_qos
date:   11 months ago
:::::: branch date: 15 hours ago
:::::: commit date: 11 months ago
config: arm64-randconfig-r2105-20261230 (https://download.01.org/0day-ci/archive/20270101/20270101154344.VlCsg01a-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 3f0bea9f3b9e ("blk-mq-debugfs: factor out a helper to register debugfs for all rq_qos")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20270101154344.VlCsg01a-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   block/blk-mq-debugfs.c:699:1-20: blk_mq_debugfs_register_sched() asserts &q->debugfs_mutex is held but lacks __must_hold(&q->debugfs_mutex) or __must_hold_shared(&q->debugfs_mutex); check prototype
   block/blk-mq-debugfs.c:718:1-20: blk_mq_debugfs_unregister_sched() asserts &q->debugfs_mutex is held but lacks __must_hold(&q->debugfs_mutex) or __must_hold_shared(&q->debugfs_mutex); check prototype
>> block/blk-mq-debugfs.c:767:1-20: blk_mq_debugfs_register_rq_qos() asserts &q->debugfs_mutex is held but lacks __must_hold(&q->debugfs_mutex) or __must_hold_shared(&q->debugfs_mutex); check prototype
   block/blk-mq-debugfs.c:784:1-20: blk_mq_debugfs_register_sched_hctx() asserts &q->debugfs_mutex is held but lacks __must_hold(&q->debugfs_mutex) or __must_hold_shared(&q->debugfs_mutex); check prototype
   block/blk-mq-debugfs.c:805:1-20: blk_mq_debugfs_unregister_sched_hctx() asserts &hctx->queue->debugfs_mutex is held but lacks __must_hold(&hctx->queue->debugfs_mutex) or __must_hold_shared(&hctx->queue->debugfs_mutex); check prototype
   block/blk-mq-debugfs.c:739:1-20: blk_mq_debugfs_unregister_rqos() asserts &rqos->disk->queue->debugfs_mutex is held but lacks __must_hold(&rqos->disk->queue->debugfs_mutex) or __must_hold_shared(&rqos->disk->queue->debugfs_mutex); check prototype

vim +767 block/blk-mq-debugfs.c

cc56694f132a8f Ming Lei 2018-12-17  764
3f0bea9f3b9e7d Yu Kuai  2026-02-02  765  void blk_mq_debugfs_register_rq_qos(struct request_queue *q)
3f0bea9f3b9e7d Yu Kuai  2026-02-02  766  {
3f0bea9f3b9e7d Yu Kuai  2026-02-02 @767  	lockdep_assert_held(&q->debugfs_mutex);
3f0bea9f3b9e7d Yu Kuai  2026-02-02  768
3f0bea9f3b9e7d Yu Kuai  2026-02-02  769  	if (q->rq_qos) {
3f0bea9f3b9e7d Yu Kuai  2026-02-02  770  		struct rq_qos *rqos = q->rq_qos;
3f0bea9f3b9e7d Yu Kuai  2026-02-02  771
3f0bea9f3b9e7d Yu Kuai  2026-02-02  772  		while (rqos) {
3f0bea9f3b9e7d Yu Kuai  2026-02-02  773  			blk_mq_debugfs_register_rqos(rqos);
3f0bea9f3b9e7d Yu Kuai  2026-02-02  774  			rqos = rqos->next;
3f0bea9f3b9e7d Yu Kuai  2026-02-02  775  		}
3f0bea9f3b9e7d Yu Kuai  2026-02-02  776  	}
3f0bea9f3b9e7d Yu Kuai  2026-02-02  777  }
3f0bea9f3b9e7d Yu Kuai  2026-02-02  778

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
