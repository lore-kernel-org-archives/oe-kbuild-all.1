Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798610107;
	b=SvFbcSpllcHhuAW0TYL9HLBqSq+Cbk5BHPUJBhZR1mMcaR04AcRxsoDP4BLkmPp1GR8d
	 Sg4UhwCxd/Xd0BQNyRdu/PqFwhZTfnKSaExKJ/BOqZ0IHDQ72eyCMlEGKSo0jJrOn3j8w
	 jzlfsoKqUeyZwquGbz1Mi+D/g92SsIQYEgkQSV0EtYcrBAHH0gsjLrOUrb+s6JJcVWxqP
	 H420zUkExMbDCv7bJTz8I4QaViVHnQOCs8Ys7ohxWTz3iW7ZmE3IJIDyEqmewOsquw6Ma
	 4beCewln3HiJKyGh2nlSe8HKY416JFD8i4vR1gnwCgc41VCA9XxheDuGPfrPa/zt55g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798610107;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=+N1CgQZavXySGtLYDFZdhAYe4K4mNt7AGordyc8u60Q=;
	b=28Qw9SbXor80f7c+rkA/uTtLLK/6l6PJjfaDRHHG7iiLPto8QRutuML/FOVjc7ElPnJg
	 4G4MyZA4qGJe5RZ19d0VDAOexfTLA2p3cpwsvRe9pMARZpsfc7R6CqmJxipDyW49z/wqK
	 qj8tpj73MWaIGZ8DvKW3sE9s6CNTVNSOHjAcVD8ULk+/5WMbzdCKzA8FdS3FKYQ3oRqI+
	 c/8gvJJgfa7R4y6KYVUVyEqlYdQ8xcaZ9pJgM3u76AL+wQH8tT/x5wTxYk2hHeCl/JrwA
	 SZkDIQY5fyAht3Jf43lccDJiJUDzTsWFeGLb9WP9b+yvdRsTdJEDpyLdLuUYmUtBEeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=Jgj4bfMl;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3310D606A335
	for <oe-kbuild-all@lists.linux.dev>; Wed, 30 Dec 2026 05:55:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3310D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=Jgj4bfMl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=+N1CgQZavXySGtLYDFZdhAYe4K4mNt7AGordyc8u60Q=;
  b=Jgj4bfMlYvfp44239osEl+UOTTq7U7sdIg2j8EE+NXnRSL2XQLbAo030
   Nq0LyIJiMo0eDLwVICseBtGlMutU6uhrYC7WqiGlwMAA20mbk4hxNXDsG
   67zR5pGi4gCEPlPaAmN1uGFCtSR0BJp3O6jl88vdq2Kbyrxbqzf+zTUot
   U=;
X-CSE-ConnectionGUID: B9HlQW3IQfebvk+s4jXjeg==
X-CSE-MsgGUID: hxgvF3YJRw2qmFYe4mMRgg==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,135,1794870000"; 
   d="scan'208";a="166713488"
Received: from 88-188-149-159.subs.proxad.net (HELO hadrien.home) ([88.188.149.159])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 06:55:05 +0100
Date: Wed, 30 Dec 2026 06:55:04 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Brian Nguyen <brian3.nguyen@intel.com>, 
    Matthew Brost <matthew.brost@intel.com>
cc: linux-kernel@vger.kernel.org, oe-kbuild-all@lists.linux.dev
Subject: drivers/gpu/drm/xe/xe_tlb_inval.c:210:1-20: xe_tlb_inval_reset_timeout()
 asserts &tlb_inval->pending_lock is held but lacks __must_hold(&tlb_inval->pending_lock)
 or __must_hold_shared(&tlb_inval->pending_lock) (fwd)
Message-ID: <a8a47c4a-1e26-bfb-f859-6e33f2a23be1@inria.fr>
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
Date: Wed, 30 Dec 2026 00:05:50 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/xe/xe_tlb_inval.c:210:1-20:
    xe_tlb_inval_reset_timeout() asserts &tlb_inval->pending_lock is held but
    lacks __must_hold(&tlb_inval->pending_lock) or
    __must_hold_shared(&tlb_inval->pending_lock)

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Matthew Brost <matthew.brost@intel.com>
CC: Brian Nguyen <brian3.nguyen@intel.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
commit: 44ece22518594ec9ffd9ab8c4c500b522278289e drm/xe: Do not forward invalid TLB invalidation seqnos to upper layers
date:   1 year, 1 month ago
:::::: branch date: 29 hours ago
:::::: commit date: 1 year, 1 month ago
config: parisc-randconfig-r2108-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229235712.EL8v2mOf-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 8.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 44ece2251859 ("drm/xe: Do not forward invalid TLB invalidation seqnos to upper layers")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229235712.EL8v2mOf-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/xe/xe_tlb_inval.c:210:1-20: xe_tlb_inval_reset_timeout() asserts &tlb_inval->pending_lock is held but lacks __must_hold(&tlb_inval->pending_lock) or __must_hold_shared(&tlb_inval->pending_lock)
   drivers/gpu/drm/xe/xe_tlb_inval.c:220:1-20: xe_tlb_inval_seqno_past() asserts &tlb_inval->pending_lock is held but lacks __must_hold(&tlb_inval->pending_lock) or __must_hold_shared(&tlb_inval->pending_lock)
   drivers/gpu/drm/xe/xe_tlb_inval.c:49:1-20: xe_tlb_inval_fence_signal() asserts &fence->tlb_inval->pending_lock is held but lacks __must_hold(&fence->tlb_inval->pending_lock) or __must_hold_shared(&fence->tlb_inval->pending_lock)

vim +210 drivers/gpu/drm/xe/xe_tlb_inval.c

fc108a8b759f52b drivers/gpu/drm/xe/xe_gt_tlb_invalidation.c Matthew Brost 2023-01-17  201
44ece22518594ec drivers/gpu/drm/xe/xe_tlb_inval.c           Matthew Brost 2025-12-13  202  /**
44ece22518594ec drivers/gpu/drm/xe/xe_tlb_inval.c           Matthew Brost 2025-12-13  203   * xe_tlb_inval_reset_timeout() - Reset TLB inval fence timeout
44ece22518594ec drivers/gpu/drm/xe/xe_tlb_inval.c           Matthew Brost 2025-12-13  204   * @tlb_inval: TLB invalidation client
44ece22518594ec drivers/gpu/drm/xe/xe_tlb_inval.c           Matthew Brost 2025-12-13  205   *
44ece22518594ec drivers/gpu/drm/xe/xe_tlb_inval.c           Matthew Brost 2025-12-13  206   * Reset the TLB invalidation timeout timer.
44ece22518594ec drivers/gpu/drm/xe/xe_tlb_inval.c           Matthew Brost 2025-12-13  207   */
44ece22518594ec drivers/gpu/drm/xe/xe_tlb_inval.c           Matthew Brost 2025-12-13  208  static void xe_tlb_inval_reset_timeout(struct xe_tlb_inval *tlb_inval)
44ece22518594ec drivers/gpu/drm/xe/xe_tlb_inval.c           Matthew Brost 2025-12-13  209  {
44ece22518594ec drivers/gpu/drm/xe/xe_tlb_inval.c           Matthew Brost 2025-12-13 @210  	lockdep_assert_held(&tlb_inval->pending_lock);
44ece22518594ec drivers/gpu/drm/xe/xe_tlb_inval.c           Matthew Brost 2025-12-13  211
44ece22518594ec drivers/gpu/drm/xe/xe_tlb_inval.c           Matthew Brost 2025-12-13  212  	mod_delayed_work(system_wq, &tlb_inval->fence_tdr,
44ece22518594ec drivers/gpu/drm/xe/xe_tlb_inval.c           Matthew Brost 2025-12-13  213  			 tlb_inval->ops->timeout_delay(tlb_inval));
44ece22518594ec drivers/gpu/drm/xe/xe_tlb_inval.c           Matthew Brost 2025-12-13  214  }
44ece22518594ec drivers/gpu/drm/xe/xe_tlb_inval.c           Matthew Brost 2025-12-13  215

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
