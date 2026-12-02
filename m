Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796178761;
	b=voxK5CQEIwmyiWepQRwY7IT3getcnUMrBHwIbvKd301gh+j/vOXEWtihN55ny0s0z4FN
	 Fbv20G5Uw+k5fQzrfQDFQgKrlPuepfB65XRROtqvAlzATIaYkMjuQFphJqeYfh1Pu6ELy
	 Knpo63zxks4H7XJFXBUUshNSKoENlLizf2DdLzXvIYWLwiOaJV+xiMUV5ecQhulVAQTyQ
	 SehTYw89C/CpyjkwO1bQNo8SjodMoyCfzy95V6RVXfVluyA0UU3mCKtLi1iPXXVOtAD8O
	 Xv9foJxzlQB2H02wn9ThFA4CSZg3jx1vevxXn1yIcOyoH7EAu2VtmMtDRaSb9CCkg4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796178761;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=HZl7d280q9vl4JM0rkme1i9GHLMkfHMcbAIMKn1lfj0=;
	b=BNWD6izIa7WG4Itu/xc+6tVk4XLccWMKHwCc0IMfyrKST2Bg2nMI+ydhfpZbpKY1Lbwh
	 9c+p3B0lVHxPJ+w+Aaa/p/9uPUGQjOIJejXDv72IOuX9+qJFunoo97mn3ytxntv8GS+Rx
	 DqZuiBpG4uL52v7f4JwJwfvknanlD4CuL+Tytsz+RSCYUyzgbJ+VQAneHOQ5P1BXn+kuU
	 5+WECDc+ZV0BkTB8Npby6wIkOOt/woLgZVNcfow8XOwJF+aoywsJ7MAQneL1KkE3YYi8X
	 oyugCjUBEK8NcOTYXKJPgTsEnk3OmCkUnxVFPVseDWJygxvoIhb9nDmCdTIt7tKtQTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lA6YC8DV;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBE5D606A33F
	for <oe-kbuild-all@lists.linux.dev>; Wed,  2 Dec 2026 02:32:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBE5D606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lA6YC8DV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796178756; x=1827714756;
  h=date:from:to:cc:subject:message-id;
  bh=HZl7d280q9vl4JM0rkme1i9GHLMkfHMcbAIMKn1lfj0=;
  b=lA6YC8DVSmt5cUapYqzPfI71c3rQ0O/7Bx7T3yhE0RpDNlW8q07ewN74
   ytUS2JKbwJYxrzdM4UmF9WAYhBWI2UzjA8RwVQWH/ZSdQAbHgWxfcOX6D
   e+PNjSP2ciOJFdFmOAC7Iwr9tcdPOPRDdE9BkHgbtUAt7mmMpxiyxWOni
   1YVYtOF5S+rOL3m/5NY3udaXUg/l7x68WYpErFMOCKfxX9JLlEI7v4IiF
   w19dwjRnl9TrpA3aElSGli9kINP7NDRs/wn0uYi7STynyfO8ivJMR30p6
   VOBHsIW4RPO6BJ9lhgD72c9JNMGKl3ed/LqzHeObo9Jj+urF7E9ZTGNAN
   Q==;
X-CSE-ConnectionGUID: wcrrwGqvTwOlcsB2xrpsaw==
X-CSE-MsgGUID: QsHAwkcBSNi8M/Zt+q/rnw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4926854"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4926854"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 18:32:36 -0800
X-CSE-ConnectionGUID: FlO3M0cmRpqwzL/hmfr4Nw==
X-CSE-MsgGUID: c9yOeQPVS4ebugiPBBbK/Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4853112"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 01 Dec 2026 18:32:34 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYa91-000000002fS-1dPO;
	Wed, 02 Dec 2026 02:32:31 +0000
Date: Wed, 02 Dec 2026 03:31:33 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android15-6.6 2/2]
 include/linux/compiler.h:57:31: warning: 'tick_cpu' is used uninitialized in
 this function
Message-ID: <20261202032209.2MKJVJfH-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Thomas,

FYI, the error/warning still remains.

tree:   https://android.googlesource.com/kernel/common android15-6.6
head:   6f372c9827ed1021144b4e7c53180d6ee14c099b
commit: a94ba5ab288780f141d741107751b4866bc24be3 [2/2] BACKPORT: timekeeping: Use READ/WRITE_ONCE() for tick_do_timer_cpu
config: arm-randconfig-2000-20261202 (https://download.01.org/0day-ci/archive/20261202/20261202032209.2MKJVJfH-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 7.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202032209.2MKJVJfH-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261202032209.2MKJVJfH-lkp@intel.com/

All warnings (new ones prefixed by >>):

   In file included from include/linux/dev_printk.h:14:0,
                    from include/linux/device.h:15,
                    from include/linux/node.h:18,
                    from include/linux/cpu.h:17,
                    from kernel/time/tick-sched.c:11:
   kernel/time/tick-sched.c: In function 'tick_sched_do_timer':
>> include/linux/compiler.h:57:31: warning: 'tick_cpu' is used uninitialized in this function [-Wuninitialized]
    #define __trace_if_var(cond) (__builtin_constant_p(cond) ? (cond) : __trace_if_value(cond))
                                  ^~~~~~~~~~~~~~~~~~~~
   kernel/time/tick-sched.c:188:6: note: 'tick_cpu' was declared here
     int tick_cpu, cpu = smp_processor_id();
         ^~~~~~~~


vim +/tick_cpu +57 include/linux/compiler.h

a15fd609ad53a63 Linus Torvalds 2019-03-20  56  
a15fd609ad53a63 Linus Torvalds 2019-03-20 @57  #define __trace_if_var(cond) (__builtin_constant_p(cond) ? (cond) : __trace_if_value(cond))
a15fd609ad53a63 Linus Torvalds 2019-03-20  58  

:::::: The code at line 57 was first introduced by commit
:::::: a15fd609ad53a631a927c6680e8fb606f42a712b tracing: Simplify "if" macro code

:::::: TO: Linus Torvalds <torvalds@linux-foundation.org>
:::::: CC: Steven Rostedt (VMware) <rostedt@goodmis.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
