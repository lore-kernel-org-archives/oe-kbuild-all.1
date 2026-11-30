Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042830;
	b=uBupzNtTcontBaJUUz9ZvE7EZAhxZ15jLin18den7A8ZkYRE/kaELzPT87ARk8eDHfwO
	 1td6uZWOqcDbhWMmNaCeusgA0kapUqfjO1HTmiCeceJE9s0+0bGAnf48t/bJlYBQGXSf4
	 v7kpD6J4T3jQCuN4lNDfWv5orCK0yt66EGV1NwQ/6Eb2MtgjJLqyDkjp9TeVCAPAwORuf
	 FUH2gtHJn9kp0YZ+4yGpJtZJIqFneqpWkfTgKK9BaMApsvNokS7ENMmnE8TWs0Ir4R8X3
	 darpLxlyv0PUQNlA3u4Rk6qXTmSXD+swzOdn1XzNnlspXXTaA9SXbEj7flLeKVXG2CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042830;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=uoaa6qfJ1LX3Xw7m9gQ29YREFuWtp4wgir8y8Vi5jIQ=;
	b=QyakIM2SoueqB01YLyqzWLeaW8VSnxhOjqV8Xhigfp4rq6v6CM6nrGYsFrVcTjn52g2X
	 TAPlA57WEKbcVQYBjOlag+fKyIj4tP3CMjFaCJaLmood3rrCR+2brRhKCm0J2NcaVH/4Y
	 oPHNDFFKcsdxJAYV562HUTJN0WZWSNwjEIC27FIR99PhECJhr7yiW7DDpD7C4HHfWTdbj
	 LX32TTYhuWEeaIK1qATRX5kv+GE0pu0BgaR9NSlXrfBVYorq8atVXQILLc1SxyJ3Nigtc
	 qqGdUfG+bkcDke2atAw0mJtem1OQqYUbdDLGuIsG1zjz8QkR0NM2Fo8+Y+HHSeqElOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="YmH+kHY/";
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6A08606A31C
	for <oe-kbuild-all@lists.linux.dev>; Mon, 30 Nov 2026 12:47:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6A08606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YmH+kHY/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796042830; x=1827578830;
  h=date:from:to:cc:subject:message-id;
  bh=uoaa6qfJ1LX3Xw7m9gQ29YREFuWtp4wgir8y8Vi5jIQ=;
  b=YmH+kHY/iozwnnsp/e6lJC2KOROhwu8P4KquIXuqq/1A0xi+QJoSXaKK
   718WkTHs38MWRfCPK/rn480SZb+aWpNaQT8dAcGM4ls1uHBknYOODvcpJ
   adjxWWI9Wf5O2riNyherktgbbD/Qm+S3fP7a/5JV7Nr+ohTyk0w0UYCa7
   j1NP66/yr0DdiWbfKDz18WJlPXucIb08+Nk65O1+ssVEo2YYRcqSYZiTX
   3dFIEA2zPL+wiwslV83Xqw2tXkwJOm7qh+CPSxPsBZBMEunUx6WXABv+S
   k2LoOFBnqi8F526kqMqcNdvd2/5J6HpeueKYXZ7evTLiGqGsnuIzoDG9O
   w==;
X-CSE-ConnectionGUID: 7R7psJ6kTl6iy42aiMTW4Q==
X-CSE-MsgGUID: 8pu6FyM7QMCBsZgsaJl3Ow==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4775830"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4775830"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 04:47:09 -0800
X-CSE-ConnectionGUID: z0X13RSqTQmE2NT+JdVYTg==
X-CSE-MsgGUID: mbjt5Vp9Rlm8uNwR8EyigQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="13103196"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 30 Nov 2026 04:47:08 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xY0mf-000000001N0-3O6E;
	Mon, 30 Nov 2026 12:47:05 +0000
Date: Mon, 30 Nov 2026 13:46:16 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:mirror-chromeos-5.10-arcvm 6/6]
 kernel/events/ring_buffer.c:22:9: sparse: sparse: incorrect type in
 assignment (different base types)
Message-ID: <20261130134106.ocoIvTwc-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common mirror-chromeos-5.10-arcvm
head:   9c511df3c4e8efdafd8096fd3e82040c7fa4edbe
commit: ef0398cf5cf150364839ffea0b0dd7c71edf2e62 [6/6] perf/ring_buffer: Allow the EPOLLRDNORM flag for poll
config: arm-randconfig-r2307-20261130 (https://download.01.org/0day-ci/archive/20261130/20261130134106.ocoIvTwc-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 15.3.0
sparse: v0.6.5-rc1-21-g84ec0658
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261130/20261130134106.ocoIvTwc-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261130134106.ocoIvTwc-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> kernel/events/ring_buffer.c:22:9: sparse: sparse: incorrect type in assignment (different base types) @@     expected int volatile @@     got restricted __poll_t @@
   kernel/events/ring_buffer.c:22:9: sparse:     expected int volatile
   kernel/events/ring_buffer.c:22:9: sparse:     got restricted __poll_t
   kernel/events/ring_buffer.c:170:14: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/events/ring_buffer.c:170:14: sparse:    struct perf_buffer [noderef] __rcu *
   kernel/events/ring_buffer.c:170:14: sparse:    struct perf_buffer *
   kernel/events/ring_buffer.c:170:14: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/events/ring_buffer.c:170:14: sparse:    struct perf_buffer [noderef] __rcu *
   kernel/events/ring_buffer.c:170:14: sparse:    struct perf_buffer *
   kernel/events/ring_buffer.c:170:14: sparse: sparse: incompatible types in comparison expression (different address spaces):
   kernel/events/ring_buffer.c:170:14: sparse:    struct perf_buffer [noderef] __rcu *
   kernel/events/ring_buffer.c:170:14: sparse:    struct perf_buffer *

vim +22 kernel/events/ring_buffer.c

    19	
    20	static void perf_output_wakeup(struct perf_output_handle *handle)
    21	{
  > 22		atomic_set(&handle->rb->poll, EPOLLIN | EPOLLRDNORM);
    23	
    24		handle->event->pending_wakeup = 1;
    25		irq_work_queue(&handle->event->pending);
    26	}
    27	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
