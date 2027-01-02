Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798888632;
	b=gXQ7l+Z51Xkc1r4HB2WYtZgoxjmuilwix1hO8Gb4/gZwatqjTUOhpfdSUSZzvCmnJ+MX
	 vHnlJmn1Brk4GwYJv7jBQ/tSZAWt+t4w9Du4g2URxApQhX3fJtkcleGk1gQy1IJElyLbj
	 0f+//cfhpeubht7xkgx/TFsMotYUMuf+DEb1SGh1tcy4kx2PNXQJms2vbK1fn/q2B/Oq6
	 x3zU26lG1iM056Ks8tGYkTAPgJu+KKv5C0o8ZlgrLrJqLkCqHfUW3QnKVtBJGOu6CA+sl
	 VQ0XdV+5UEVYYdunT306pRomdu+1bzpIboDt7zskBB0a/7cOQ8iOQIzOClsk6DkGj7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798888632;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Nlom8stB32t45unCitZ/eLXTgpOH2SVFRi/VrysruPU=;
	b=1TBr0Xb28M5v0eOPOPO6YvkqrYvp76p9DZdeRNHUjvhpT0ETgcFh3EOaXWz4JeIPPXza
	 JFf9YTDEsqS7NaMqiwop9146nrlOXEJ4nWiHwYvVa1poFdA4g+e/TFbpl2WofiwkzDKSO
	 RPeTrn0BJwUzZ1z8cFcKygW8kRTcgyGcnC8PCIU1m7jGQkBRY/syZbckwKwYEdsuA98En
	 FGRjDEEc8rvgCRjaie5Xq5LbT9ijlkO27eVTr9mACCDV4OIKMrAR1ACv8/xrd1n5ahUWZ
	 vQdj/tNhptTm9x7Cxvn8KcLFU5XxpiouJJ5BoZ2OneuBC/dwbChEvodPWBgEn+ej/VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lQOHmqkQ;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D4C1606A688
	for <oe-kbuild-all@lists.linux.dev>; Sat,  2 Jan 2027 11:17:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D4C1606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lQOHmqkQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798888633; x=1830424633;
  h=date:from:to:cc:subject:message-id;
  bh=Nlom8stB32t45unCitZ/eLXTgpOH2SVFRi/VrysruPU=;
  b=lQOHmqkQD4A1imtpyEwO+OHjN+C4jdLAxm+h62FEJUD/KOfpVG2VXnZL
   00ui1JGIwrk9fn4fAz01hSToEYQ7wLAmuoQiad1n7qXtvRS4uP94kMpbn
   1lmjz+6F6sUSFLPKFrEDofTZeSAKrZwgBv4TaqR7HzlhDusGHL+WYvjPz
   FN9uCNLDvxKnLl/JmcyrnDowjb2OeonBvId7f76rWBQ4Wc6b4Jnc6xplt
   KCeBRDZ+5f3z8htWAu5HqHLelQomDCGvwdBXtu19cdvpwVX43oYzVCYai
   2OYxVcDZsorG6m5SPTm7oFaSGNGpwYdJOecN9LtPWa4Ndk9qcUvzy2uT9
   w==;
X-CSE-ConnectionGUID: hlm/hbMDQ3WJNfZbQhpslg==
X-CSE-MsgGUID: vDnhE7hPTq+AJij58zG2dw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7307015"
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="7307015"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Jan 2027 03:17:11 -0800
X-CSE-ConnectionGUID: +ECxFJk+TlWMQBbgjV4K1g==
X-CSE-MsgGUID: YBxN29YqQWO6SdurqlyXlQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="20950620"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 02 Jan 2027 03:17:09 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjx6h-000000001FZ-0E1B;
	Sat, 02 Jan 2027 11:17:07 +0000
Date: Sat, 02 Jan 2027 12:16:57 +0100
From: kernel test robot <lkp@intel.com>
To: Jiayuan Chen <jiayuan.chen@shopee.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Alexei Starovoitov <ast@kernel.org>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Subject: kernel/bpf/cpumap.c:728:1-20: bq_flush_to_queue() asserts
 &bq->bq_lock is held but lacks __must_hold(&bq->bq_lock) or
 __must_hold_shared(&bq->bq_lock)
Message-ID: <20270102121406.icV1fgJe-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   4282ca8931bb8199f569bb2bb46752b22b6b31f4
commit: 869c63d5975d55e97f6b168e885452b3da20ea47 bpf: Fix race in cpumap on PREEMPT_RT
date:   10 months ago
config: riscv-randconfig-r2100-20261230 (https://download.01.org/0day-ci/archive/20270102/20270102121406.icV1fgJe-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 869c63d5975d ("bpf: Fix race in cpumap on PREEMPT_RT")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270102121406.icV1fgJe-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> kernel/bpf/cpumap.c:728:1-20: bq_flush_to_queue() asserts &bq->bq_lock is held but lacks __must_hold(&bq->bq_lock) or __must_hold_shared(&bq->bq_lock)

vim +728 kernel/bpf/cpumap.c

   719	
   720	static void bq_flush_to_queue(struct xdp_bulk_queue *bq)
   721	{
   722		struct bpf_cpu_map_entry *rcpu = bq->obj;
   723		unsigned int processed = 0, drops = 0;
   724		const int to_cpu = rcpu->cpu;
   725		struct ptr_ring *q;
   726		int i;
   727	
 > 728		lockdep_assert_held(&bq->bq_lock);
   729	
   730		if (unlikely(!bq->count))
   731			return;
   732	
   733		q = rcpu->queue;
   734		spin_lock(&q->producer_lock);
   735	
   736		for (i = 0; i < bq->count; i++) {
   737			struct xdp_frame *xdpf = bq->q[i];
   738			int err;
   739	
   740			err = __ptr_ring_produce(q, xdpf);
   741			if (err) {
   742				drops++;
   743				xdp_return_frame_rx_napi(xdpf);
   744			}
   745			processed++;
   746		}
   747		bq->count = 0;
   748		spin_unlock(&q->producer_lock);
   749	
   750		__list_del_clearprev(&bq->flush_node);
   751	
   752		/* Feedback loop via tracepoints */
   753		trace_xdp_cpumap_enqueue(rcpu->map_id, processed, drops, to_cpu);
   754	}
   755	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
