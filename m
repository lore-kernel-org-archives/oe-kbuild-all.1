Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546773;
	b=gg5weIC8RPk7Zw19FzsvshWZplZCj161garVORih1Ew9+usChwCTAvAph6tjXifsNKyw
	 uvWoO8oPNadDrUlTZHwW7WGa2UQ8izWq4y/unFJ/HJ01Ac5qPzc0hs0sHa7Y+N4+1dHkg
	 IEiCERh7w2Qz0IO5OY6EyTFVLhrSJHB7IyT3LrBzEUXDybbSRBJ5iqLEc2OJ2dttkK+94
	 TCKnraxZ35vNVacb+3HPIUjDxhgonK/5XSNzHyaxW2Len+c0Pg/nW+YEq3+H8YBpesElP
	 xZZbxIK0WouLn00SlsaTu6mJ1V86U0TxfEPyC/1e4F9Qi+eu2xG8cxvY7A8Rt5bCqNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546773;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=2B2JgTbVChZZIKc8M6td/gNIU8lFTxFK/K503Kt0ayA=;
	b=oMQpMzub0D5hI1/fiTOJF7K5wdEea2NP21Cg4i653jZ3HBlabjFWA3Iide6vmTu26jPS
	 Q4XbPTCZKH7p9XdksPh6dV4AhGOAMcvWTWaNoXKqKoFbc3GLjYxaf6k880bR2HdnaNPFG
	 F9bbZi3UpbS4heG7vrOEWE+ifygql0qjndcDK5bLEnIZynWTqGHaIHCmH9nJeMw8wFc/Z
	 nk3iZqYPVBQfaL8aW8Qjz4HU4b+ydOySRsSzTT/tbuyVNNisgw47f9mXidt+G9J4qfkqm
	 t9pB15Dp5dOIEu+uIPSn92wNeBiaBgqRdXJMf49C1cSin80fKxsISnG7ykdCUn5hSPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=poZEjMsr;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B81E606A683
	for <oe-kbuild-all@lists.linux.dev>; Tue, 29 Dec 2026 12:19:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B81E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=poZEjMsr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=2B2JgTbVChZZIKc8M6td/gNIU8lFTxFK/K503Kt0ayA=;
  b=poZEjMsreDjrBAn/SapstNErdj5vuiqgXwStgqBf1eZJeYY6rh6+IKxq
   JC2NXhwpuxy6xHGAgSBT1G+HcogMJnw0Xw2l7Fh55XgzyPQ+PQBdJLmyC
   6WXAwfDra5jSAsOoimzOaWmIk0D3XY+MS6Shw0lggeaJ73bjslSmZxJe0
   U=;
X-CSE-ConnectionGUID: cg0FvM6GSlWxr9FcvayP9A==
X-CSE-MsgGUID: gGvQo0UERI+1Jvilb1SWBg==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,133,1794870000"; 
   d="scan'208";a="166675919"
Received: from 88-188-149-159.subs.proxad.net (HELO hadrien.home) ([88.188.149.159])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 13:19:23 +0100
Date: Tue, 29 Dec 2026 13:19:23 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Karol Wachowski <karol.wachowski@linux.intel.com>
cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org, 
    Maciej Falkowski <maciej.falkowski@linux.intel.com>, 
    Lizhi Hou <lizhi.hou@amd.com>
Subject: drivers/accel/ivpu/ivpu_job.c:328:1-20: ivpu_cmdq_destroy() asserts
 &file_priv->lock is held but lacks __must_hold(&file_priv->lock) or
 __must_hold_shared(&file_priv->lock) (fwd)
Message-ID: <8c53d1d6-abf5-b73e-ec4f-bf4b236138d8@inria.fr>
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

Using __must_hold allows clang to check the callers.

julia

---------- Forwarded message ----------
Date: Tue, 29 Dec 2026 13:09:30 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/accel/ivpu/ivpu_job.c:328:1-20: ivpu_cmdq_destroy() asserts
    &file_priv->lock is held but lacks __must_hold(&file_priv->lock) or
    __must_hold_shared(&file_priv->lock)

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Karol Wachowski <karol.wachowski@linux.intel.com>
CC: Maciej Falkowski <maciej.falkowski@linux.intel.com>
CC: Lizhi Hou <lizhi.hou@amd.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
commit: 86a14330bf0598ce89177cebcc19e2cf810abf44 accel/ivpu: Limit number of maximum contexts and doorbells per user
date:   10 months ago
:::::: branch date: 18 hours ago
:::::: commit date: 10 months ago
config: x86_64-randconfig-2102-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229130529.GBcQ4Ddz-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 86a14330bf05 ("accel/ivpu: Limit number of maximum contexts and doorbells per user")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229130529.GBcQ4Ddz-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/accel/ivpu/ivpu_job.c:166:1-20: ivpu_cmdq_create() asserts &file_priv->lock is held but lacks __must_hold(&file_priv->lock) or __must_hold_shared(&file_priv->lock)
   drivers/accel/ivpu/ivpu_job.c:270:1-20: ivpu_cmdq_register() asserts &file_priv->lock is held but lacks __must_hold(&file_priv->lock) or __must_hold_shared(&file_priv->lock)
   drivers/accel/ivpu/ivpu_job.c:295:1-20: ivpu_cmdq_unregister() asserts &file_priv->lock is held but lacks __must_hold(&file_priv->lock) or __must_hold_shared(&file_priv->lock)
>> drivers/accel/ivpu/ivpu_job.c:328:1-20: ivpu_cmdq_destroy() asserts &file_priv->lock is held but lacks __must_hold(&file_priv->lock) or __must_hold_shared(&file_priv->lock)
   drivers/accel/ivpu/ivpu_job.c:339:1-20: ivpu_cmdq_acquire_legacy() asserts &file_priv->lock is held but lacks __must_hold(&file_priv->lock) or __must_hold_shared(&file_priv->lock)
   drivers/accel/ivpu/ivpu_job.c:360:1-20: ivpu_cmdq_acquire() asserts &file_priv->lock is held but lacks __must_hold(&file_priv->lock) or __must_hold_shared(&file_priv->lock)
   drivers/accel/ivpu/ivpu_job.c:376:1-20: ivpu_cmdq_release_all_locked() asserts &file_priv->lock is held but lacks __must_hold(&file_priv->lock) or __must_hold_shared(&file_priv->lock); check prototype
   drivers/accel/ivpu/ivpu_job.c:425:1-20: ivpu_context_abort_locked() asserts &file_priv->lock is held but lacks __must_hold(&file_priv->lock) or __must_hold_shared(&file_priv->lock); check prototype
   drivers/accel/ivpu/ivpu_job.c:572:1-20: ivpu_job_remove_from_submitted_jobs() asserts &vdev->submitted_jobs_lock is held but lacks __must_hold(&vdev->submitted_jobs_lock) or __must_hold_shared(&vdev->submitted_jobs_lock)
   drivers/accel/ivpu/ivpu_job.c:585:1-20: ivpu_job_handle_engine_error() asserts &vdev->submitted_jobs_lock is held but lacks __must_hold(&vdev->submitted_jobs_lock) or __must_hold_shared(&vdev->submitted_jobs_lock); check prototype
   drivers/accel/ivpu/ivpu_job.c:625:1-20: ivpu_job_signal_and_destroy() asserts &vdev->submitted_jobs_lock is held but lacks __must_hold(&vdev->submitted_jobs_lock) or __must_hold_shared(&vdev->submitted_jobs_lock)

vim +328 drivers/accel/ivpu/ivpu_job.c

950942b4813f8c4 Karol Wachowski 2025-01-07  325
465a3914b254f82 Karol Wachowski 2025-01-07  326  static void ivpu_cmdq_destroy(struct ivpu_file_priv *file_priv, struct ivpu_cmdq *cmdq)
950942b4813f8c4 Karol Wachowski 2025-01-07  327  {
86a14330bf0598c Karol Wachowski 2026-03-02 @328  	lockdep_assert_held(&file_priv->lock);
465a3914b254f82 Karol Wachowski 2025-01-07  329  	ivpu_cmdq_unregister(file_priv, cmdq);
465a3914b254f82 Karol Wachowski 2025-01-07  330  	xa_erase(&file_priv->cmdq_xa, cmdq->id);
465a3914b254f82 Karol Wachowski 2025-01-07  331  	ivpu_cmdq_free(file_priv, cmdq);
950942b4813f8c4 Karol Wachowski 2025-01-07  332  }
950942b4813f8c4 Karol Wachowski 2025-01-07  333

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
