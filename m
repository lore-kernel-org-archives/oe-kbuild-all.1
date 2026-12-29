Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798553228;
	b=s+N2cshcwTuflPmmGYZWOj7QzJKOcXW2xHrjmw/PFfNNxygBpm5Tdq23jwr79IhxS+iq
	 CRS+f6zg7c9NR00rLUOWSlHSWAsyro5btVvTAIpWysdE/keCANKTWd9T3jNcjUjCJAT0z
	 R3iHif0gweOr9mMOq9FBp/Z7w20tqyc9ZBIZJrkhEYIQcku3UOvEday89zBE/qJjxWXIY
	 g1hxba4cGpIOMzRtIIjJLQW5xuppMiacRuHs5981qZLXDo/zsvZuTSVS/MsfbRlGIlujx
	 wuNnOkKL68U3CuB/heLe+GXwWDwI+exbGzAluJTvcdCq05YCDmSZ41BCdoN7PnMyYwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798553228;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=rZhrMxrcMAw3FnfhMpgERUaKU6dKvhf2XiyJLtfloOk=;
	b=Ou5Q0FaPB7MeFLlcIgL+7Ep8UoQdQ93xoBfz4fH3MRldCzLJbQgUPKimhuJ7R2/Elxvq
	 Ctpnqq1H8h2Qyeor4LIQ+XdHVzCioFwjHklzV/OaVtxbVYA8D1kgYHTCfYLri2vauINst
	 opC6d+IcA9ZZIBzaskC/8/PqRkv8JQScwB0BPBBJRFsKooNs43leFTPdvuKqnycMXkz7a
	 WP2tqb30pRG7+S5Y+J5Wc0u7HTJGhsqgxRZEf16f9Z5EyD34gz800zYgBq1tJLzjlaJRQ
	 DSyiO1ncWqaD81K6eAV9tWD/fhj1i3EhdVvVinSOj/cM63/vFHtv1YCmmHOAkntkvvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=bFIOi3yV;
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AAB2606A6A1
	for <oe-kbuild-all@lists.linux.dev>; Tue, 29 Dec 2026 14:07:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AAB2606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=bFIOi3yV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=rZhrMxrcMAw3FnfhMpgERUaKU6dKvhf2XiyJLtfloOk=;
  b=bFIOi3yVsSB+zTrgBR7J/vZku84b8kG+97lHaY/2kDk75p2NHAGTCY0p
   A18E5JS9FmNjAZuySMu8u77dptoD3FFz8SkC1n+VC7kakHUnMY/k9t51l
   XfRJNRukOloTFbuyJBhiGJx0pIHaPTGyaFDuY4EXm9D99yRPi39XzbMps
   Y=;
X-CSE-ConnectionGUID: ODcPeN1lRsqUnx5gnL08AQ==
X-CSE-MsgGUID: EmZOOUqiSsmJ4CHOrS1vRQ==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,133,1794870000"; 
   d="scan'208";a="312185339"
Received: from 88-188-149-159.subs.proxad.net (HELO hadrien.home) ([88.188.149.159])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 15:07:02 +0100
Date: Tue, 29 Dec 2026 15:07:02 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Karol Wachowski <karol.wachowski@linux.intel.com>
cc: Andrzej Kacprowski <andrzej.kacprowski@linux.intel.com>, 
    linux-kernel@vger.kernel.org, oe-kbuild-all@lists.linux.dev
Subject: drivers/accel/ivpu/ivpu_job.c:640:1-20: ivpu_job_signal() asserts
 &vdev->submitted_jobs_lock is held but lacks __must_hold(&vdev->submitted_jobs_lock)
 or __must_hold_shared(&vdev->submitted_jobs_lock) (fwd)
Message-ID: <174b33ca-815b-26bb-1786-453cea7f6f7@inria.fr>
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
Date: Tue, 29 Dec 2026 15:02:56 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/accel/ivpu/ivpu_job.c:640:1-20: ivpu_job_signal() asserts
    &vdev->submitted_jobs_lock is held but lacks
    __must_hold(&vdev->submitted_jobs_lock) or
    __must_hold_shared(&vdev->submitted_jobs_lock)

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Karol Wachowski <karol.wachowski@linux.intel.com>
CC: Andrzej Kacprowski <andrzej.kacprowski@linux.intel.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
commit: 85c9cc2d25f80534c1623621264018a655869cb2 accel/ivpu: Use threaded IRQ for IPC callback processing
date:   7 months ago
:::::: branch date: 20 hours ago
:::::: commit date: 7 months ago
config: x86_64-randconfig-2102-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229145713.rtbDF34K-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 85c9cc2d25f8 ("accel/ivpu: Use threaded IRQ for IPC callback processing")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229145713.rtbDF34K-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/accel/ivpu/ivpu_job.c:166:1-20: ivpu_cmdq_create() asserts &file_priv->lock is held but lacks __must_hold(&file_priv->lock) or __must_hold_shared(&file_priv->lock)
   drivers/accel/ivpu/ivpu_job.c:270:1-20: ivpu_cmdq_register() asserts &file_priv->lock is held but lacks __must_hold(&file_priv->lock) or __must_hold_shared(&file_priv->lock)
   drivers/accel/ivpu/ivpu_job.c:295:1-20: ivpu_cmdq_unregister() asserts &file_priv->lock is held but lacks __must_hold(&file_priv->lock) or __must_hold_shared(&file_priv->lock)
   drivers/accel/ivpu/ivpu_job.c:328:1-20: ivpu_cmdq_destroy() asserts &file_priv->lock is held but lacks __must_hold(&file_priv->lock) or __must_hold_shared(&file_priv->lock)
   drivers/accel/ivpu/ivpu_job.c:339:1-20: ivpu_cmdq_acquire_legacy() asserts &file_priv->lock is held but lacks __must_hold(&file_priv->lock) or __must_hold_shared(&file_priv->lock)
   drivers/accel/ivpu/ivpu_job.c:360:1-20: ivpu_cmdq_acquire() asserts &file_priv->lock is held but lacks __must_hold(&file_priv->lock) or __must_hold_shared(&file_priv->lock)
   drivers/accel/ivpu/ivpu_job.c:376:1-20: ivpu_cmdq_release_all_locked() asserts &file_priv->lock is held but lacks __must_hold(&file_priv->lock) or __must_hold_shared(&file_priv->lock); check prototype
   drivers/accel/ivpu/ivpu_job.c:425:1-20: ivpu_context_abort_locked() asserts &file_priv->lock is held but lacks __must_hold(&file_priv->lock) or __must_hold_shared(&file_priv->lock); check prototype
   drivers/accel/ivpu/ivpu_job.c:586:1-20: ivpu_job_remove_from_submitted_jobs() asserts &vdev->submitted_jobs_lock is held but lacks __must_hold(&vdev->submitted_jobs_lock) or __must_hold_shared(&vdev->submitted_jobs_lock)
   drivers/accel/ivpu/ivpu_job.c:599:1-20: ivpu_job_handle_engine_error() asserts &vdev->submitted_jobs_lock is held but lacks __must_hold(&vdev->submitted_jobs_lock) or __must_hold_shared(&vdev->submitted_jobs_lock); check prototype
>> drivers/accel/ivpu/ivpu_job.c:640:1-20: ivpu_job_signal() asserts &vdev->submitted_jobs_lock is held but lacks __must_hold(&vdev->submitted_jobs_lock) or __must_hold_shared(&vdev->submitted_jobs_lock)

vim +640 drivers/accel/ivpu/ivpu_job.c

40527034d1d571 Andrzej Kacprowski 2025-10-08  635
85c9cc2d25f805 Karol Wachowski    2026-06-11  636  static struct ivpu_job *ivpu_job_signal(struct ivpu_device *vdev, u32 job_id, u32 job_status)
40527034d1d571 Andrzej Kacprowski 2025-10-08  637  {
40527034d1d571 Andrzej Kacprowski 2025-10-08  638  	struct ivpu_job *job;
40527034d1d571 Andrzej Kacprowski 2025-10-08  639
40527034d1d571 Andrzej Kacprowski 2025-10-08 @640  	lockdep_assert_held(&vdev->submitted_jobs_lock);
40527034d1d571 Andrzej Kacprowski 2025-10-08  641
40527034d1d571 Andrzej Kacprowski 2025-10-08  642  	job = xa_load(&vdev->submitted_jobs_xa, job_id);
cd7272215c4467 Jacek Lawrynowicz  2023-01-17  643  	if (!job)
85c9cc2d25f805 Karol Wachowski    2026-06-11  644  		return NULL;
cd7272215c4467 Jacek Lawrynowicz  2023-01-17  645
40527034d1d571 Andrzej Kacprowski 2025-10-08  646  	ivpu_job_remove_from_submitted_jobs(vdev, job_id);
40527034d1d571 Andrzej Kacprowski 2025-10-08  647
40527034d1d571 Andrzej Kacprowski 2025-10-08  648  	if (job->job_status == VPU_JSM_STATUS_SUCCESS) {
cd7272215c4467 Jacek Lawrynowicz  2023-01-17  649  		if (job->file_priv->has_mmu_faults)
40527034d1d571 Andrzej Kacprowski 2025-10-08  650  			job->job_status = DRM_IVPU_JOB_STATUS_ABORTED;
40527034d1d571 Andrzej Kacprowski 2025-10-08  651  		else
40527034d1d571 Andrzej Kacprowski 2025-10-08  652  			job->job_status = job_status;
40527034d1d571 Andrzej Kacprowski 2025-10-08  653  	}
cd7272215c4467 Jacek Lawrynowicz  2023-01-17  654
40527034d1d571 Andrzej Kacprowski 2025-10-08  655  	job->bos[CMD_BUF_IDX]->job_status = job->job_status;
cd7272215c4467 Jacek Lawrynowicz  2023-01-17  656  	dma_fence_signal(job->done_fence);
cd7272215c4467 Jacek Lawrynowicz  2023-01-17  657
7cb8d38a068291 Jakub Pawlak       2024-09-30  658  	trace_job("done", job);
31660b406d872b Karol Wachowski    2025-04-01  659  	ivpu_dbg(vdev, JOB, "Job complete:  id %3u ctx %2d cmdq_id %u engine %d status 0x%x\n",
40527034d1d571 Andrzej Kacprowski 2025-10-08  660  		 job->job_id, job->file_priv->ctx.id, job->cmdq_id, job->engine_idx,
40527034d1d571 Andrzej Kacprowski 2025-10-08  661  		 job->job_status);
cd7272215c4467 Jacek Lawrynowicz  2023-01-17  662
58cde80f45a2b1 Stanislaw Gruszka  2023-11-13  663  	ivpu_stop_job_timeout_detection(vdev);
58cde80f45a2b1 Stanislaw Gruszka  2023-11-13  664
5bbccadaf33eea Karol Wachowski    2025-01-07  665  	if (!xa_empty(&vdev->submitted_jobs_xa))
5bbccadaf33eea Karol Wachowski    2025-01-07  666  		ivpu_start_job_timeout_detection(vdev);
5bbccadaf33eea Karol Wachowski    2025-01-07  667
85c9cc2d25f805 Karol Wachowski    2026-06-11  668  	return job;
85c9cc2d25f805 Karol Wachowski    2026-06-11  669  }
85c9cc2d25f805 Karol Wachowski    2026-06-11  670

:::::: The code at line 640 was first introduced by commit
:::::: 40527034d1d5719f9e87ccd4382a83c6865b3d8f accel/ivpu: Return correct job error status

:::::: TO: Andrzej Kacprowski <andrzej.kacprowski@linux.intel.com>
:::::: CC: Karol Wachowski <karol.wachowski@linux.intel.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
