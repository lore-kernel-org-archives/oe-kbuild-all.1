Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796258678;
	b=ABZxNMYhw/ipVW90Pbwt+rZaESZ5uO0elazoHRdSTIQxmnsnx+ekJKcArJhacADNaV7n
	 PUWuNaWYoSTSdOMx2teVik/bBXAiB5uAIQHKnMxtyDPIgunMUSW2zkJUKO5yVmKCL1nqn
	 8L+wMaZVQR+F2fc4jVSJvkBAzUpiVCPSGCn6WrPLgtIjHUpTeD51hh0YOLeKxda6Br6xk
	 NXJehPbyAZjdAz0f3kd+0MpERtB7CgAnfjcVc/wSgxYMr7U/rcstsoIhxgI6iIrj0S10V
	 bIIjOPOTncZL5hO86jmetH9BJHRndXMOU9ZiA5O6GcTkvbNPCXjzSkr04he1CPVl4wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796258678;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=u3GEqHLh1Ai/w9iWfSNIJd5dwS7bFMe6VMLv/bqOZnY=;
	b=cagN73Qch8n8Dz9nKZtx5mVqSlmuExZGLfkeh+8rFrVCmkiR3P9KZ3TwWZEyxl03EVGh
	 85omq97WdrbYybmlxttsQp89TvKz5E1YCWqqAOnMpkVWchmpTZF5Y3Y8xVLYRG5+wNHCS
	 Asm3rQy97g0ofXp8H1sPLd0wNBBVlo9MXGRqWNW5s5j6lNMLvBqIflDzTtrGGi+D2YEeo
	 IJHgPalyRzPDUF+oIF/tMFw7KIlqHNl03euQpuOGTMAkriKmR5N6T8Vjozr1hO04ansUI
	 /9/yIfQT7I1yYGOe+nwlNedT6AgbSrQQjWGHtU5vN4ciPQmU6+zb9lfX+CeFmNq3lIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bWynTPh2;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E626B606A322
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 00:44:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E626B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bWynTPh2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796258678; x=1827794678;
  h=date:from:to:cc:subject:message-id;
  bh=u3GEqHLh1Ai/w9iWfSNIJd5dwS7bFMe6VMLv/bqOZnY=;
  b=bWynTPh2JKRPyhq50gqGzwMAPQFwXkUWE/tDsfzjve+mHuAtbz8beHxi
   xv85iZdjpB2YZFtlo1hxZaDJzxytuHNzWomFCOoIhrY3GwUQiG5eG5Y8Y
   LUqQyw9eAzPyJEXphx2+CX8UoTXl5gns9WsR+0M4tcJvL37RCqmfRDVvz
   YWj/v0sYOdJmdBoZ7VINjt44GgDMWoh2ZrukwhI79n//TYkOyEozEDf4P
   8fjg4s5w3rW+LLspFd77P5ZjzcTXekcgEumHqI84D2Cx52ea3MVzHhQqO
   ky8IVHa5hcs7iE9x53U0SYwtF9e46ibCc7IAARQTp53VgQey5WsympJXV
   A==;
X-CSE-ConnectionGUID: ozDpKvTZS1WicNWkIplcDg==
X-CSE-MsgGUID: DoIyorTiSPyOtIbTmSQeKg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5247301"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5247301"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 16:44:37 -0800
X-CSE-ConnectionGUID: Y3IAd2iOQ42G7tQYJLmJZw==
X-CSE-MsgGUID: kkraoBqiRGqb69LSozwpuA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13649533"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 02 Dec 2026 16:44:37 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYuw5-000000003Mo-3aqr;
	Thu, 03 Dec 2026 00:44:33 +0000
Date: Thu, 03 Dec 2026 01:44:07 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android15-6.6 6/6]
 arch/arm64/kvm/hyp/nvhe/trace.c:174:15: warning: no previous prototype for
 'rb_event_size'
Message-ID: <20261203013710.3n9ImS2d-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Vincent,

FYI, the error/warning still remains.

tree:   https://android.googlesource.com/kernel/common android15-6.6
head:   a88711805158e768eb3ff5d1a0a45216fe7c8847
commit: 794f874404060e7e14863872950b53e6a7aa9b68 [6/6] ANDROID: KVM: arm64: Add tracing support for the nVHE hyp
config: arm64-randconfig-r2110-20261202 (https://download.01.org/0day-ci/archive/20261203/20261203013710.3n9ImS2d-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 13.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203013710.3n9ImS2d-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203013710.3n9ImS2d-lkp@intel.com/

All warnings (new ones prefixed by >>):

   arch/arm64/kvm/hyp/nvhe/trace.c: In function 'rb_move_tail':
   arch/arm64/kvm/hyp/nvhe/trace.c:134:56: warning: variable 'new_head' set but not used [-Wunused-but-set-variable]
     134 |         struct hyp_buffer_page *tail_page, *new_tail, *new_head;
         |                                                        ^~~~~~~~
   arch/arm64/kvm/hyp/nvhe/trace.c: At top level:
>> arch/arm64/kvm/hyp/nvhe/trace.c:174:15: warning: no previous prototype for 'rb_event_size' [-Wmissing-prototypes]
     174 | unsigned long rb_event_size(unsigned long length)
         |               ^~~~~~~~~~~~~


vim +/rb_event_size +174 arch/arm64/kvm/hyp/nvhe/trace.c

   130	
   131	static struct hyp_buffer_page *
   132	rb_move_tail(struct hyp_rb_per_cpu *cpu_buffer)
   133	{
 > 134		struct hyp_buffer_page *tail_page, *new_tail, *new_head;
   135	
   136		tail_page = cpu_buffer->tail_page;
   137		new_tail = rb_next_page(tail_page);
   138	again:
   139		/*
   140		 * We caught the reader ... Let's try to move the head page.
   141		 * The writer can only rely on ->next links to check if this is head.
   142		 */
   143		if ((unsigned long)tail_page->list.next & HYP_RB_PAGE_HEAD) {
   144			/* The reader moved the head in between */
   145			if (!rb_set_flag(tail_page, HYP_RB_PAGE_UPDATE))
   146				goto again;
   147	
   148			WRITE_ONCE(cpu_buffer->meta->overrun,
   149				   cpu_buffer->meta->overrun + new_tail->entries);
   150			WRITE_ONCE(cpu_buffer->meta->pages_lost,
   151				   cpu_buffer->meta->pages_lost + 1);
   152	
   153			/* Move the head */
   154			rb_set_flag(new_tail, HYP_RB_PAGE_HEAD);
   155	
   156			/* The new head is in place, reset the update flag */
   157			rb_set_flag(tail_page, 0);
   158	
   159			new_head = rb_next_page(new_tail);
   160		}
   161	
   162		local_set(&new_tail->page->commit, 0);
   163	
   164		new_tail->write = 0;
   165		new_tail->entries = 0;
   166	
   167		WRITE_ONCE(cpu_buffer->meta->pages_touched,
   168			   cpu_buffer->meta->pages_touched + 1);
   169		cpu_buffer->tail_page = new_tail;
   170	
   171		return new_tail;
   172	}
   173	
 > 174	unsigned long rb_event_size(unsigned long length)
   175	{
   176		struct ring_buffer_event *event;
   177	
   178		return length + RB_EVNT_HDR_SIZE + sizeof(event->array[0]);
   179	}
   180	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
