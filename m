Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795997380;
	b=ysApYZwMP5rY6Y9ERVvL8r5a3GVgj/E3l0xEAHK7ntm1fp1yGGlxwdVF9nYOUejLsuMg
	 8BmrZUES8wbx82I5mND2GOBOnF8JfwAcDN1fyShA/T303fiSzxY5Hll8ytl48VTjN83lM
	 weipS968QG1PicG1+L+cWanwSaWTIjG4LnVJp8ceb8ichQWcfCKLXE6N0y5iAEOybMvcV
	 zQjd2dqvrXZDzlN6+sNedW5wojuHwCzL4V95KtwZyhOcb9cq75VQ+ihDynDCB2kglZuqp
	 c28whkyEIP5m5YjdHFqety472FS+R8N683rML/hSu0QzonfRsMvVSpqnzyzlgk2IFPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795997380;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=zgahPsEbZV6LmbJ5OkqYXb+IlNugS5Lkz1DG8D7X8fY=;
	b=1qUzdz+kPzxYRI9eH592zD0VyfuIMD6+CS/n+OexfWkAnns61+joGG6GLcm3B/iK/jaj
	 d/bs8B07ZAvnoMRPT9sJN6tk69zg2i+dt3qnrVagm3gKqweInsLyu+rAbknlS0ZsyEf9r
	 X2u7Z8fkeXpXq0/67QPCyeozQHjPwFUStZFzo27QDCJZH3jAHd44eDXds9MnBBn5atmuN
	 9yLMvEb2lWp4gbecWyvxIw7fns+xgjJNU8DYHTT88OTPhazFnucuBgkTIIYb+Pql4oqsC
	 A8ZPWbzwT1lIWfo3knGYjEd/vBrHcpw8wN5pv9ATE8zIQ/exQplANs1FhCe/LIyiWbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UuoeLian;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E4FC606A31C
	for <oe-kbuild-all@lists.linux.dev>; Mon, 30 Nov 2026 00:09:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E4FC606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UuoeLian
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795997379; x=1827533379;
  h=date:from:to:cc:subject:message-id;
  bh=nBqOU4pSu6rZf9tcgZX4IJ68Yw+sQunCSjvuPFYOczA=;
  b=UuoeLianKak86+cV1kAWGxblg8bEN9isKx0ZgarHiYUSZ2QOQ3Yn/iZK
   rIDnT4B+7QNZrtr7MLagdhuc21caYujSC/pzgOi1r0CFWEFL9Ysv34BDh
   5xRtyDahKzk93ppbDi5LDVo5XFobIuLmlaSRkai6Xb4g+igmyj3XLN8fu
   JVPg6eOq3NSFnWXQ0CAowCG3VlaYUw+KdIy/8GgJrD1hVADNF9ctyjU3X
   tPHxFH9Luw5HdgAUCsY9ljWuryXTwDTKE3IrrtHfXDU6xVcsIvy40bQb3
   mX1l2WQTQehocc3LDFoGvzjkGU/4me7r3L2PmFW5YoxQrdtEcrK8Y2SQF
   A==;
X-CSE-ConnectionGUID: djuzaOyESzegQ6PmLp35Kg==
X-CSE-MsgGUID: gJi1rT0XQR6M0PnObjNyvQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4881939"
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="4881939"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 16:09:38 -0800
X-CSE-ConnectionGUID: UYy9MywXR7GVkDMKPNV5YA==
X-CSE-MsgGUID: TQdj7tK6TryX03aY8OOINg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="13405498"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 29 Nov 2026 16:09:37 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXoxa-000000001Bm-2qCR;
	Mon, 30 Nov 2026 00:09:34 +0000
Date: Mon, 30 Nov 2026 01:08:38 +0100
From: kernel test robot <lkp@intel.com>
To: Sofus Forstreuter <sofus.c@icloud.com>
Cc: oe-kbuild-all@lists.linux.dev, Janne Grunau <j@jannau.net>
Subject: [asahilinux:bits/240-isp 103/104]
 include/linux/kern_levels.h:5:25: warning: format '%llx' expects argument of
 type 'long long unsigned int', but argument 5 has type 'dma_addr_t' {aka
 'unsigned int'}
Message-ID: <20261130010321.rcdJpfOG-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/AsahiLinux/linux bits/240-isp
head:   a8d695c590dce32e51a585ee96711819849e01be
commit: b54dfc3afc672adcc4c3b6a17e3641a1ca8e931c [103/104] media: apple: msr: drop logging registers
config: sh-allmodconfig (https://download.01.org/0day-ci/archive/20261130/20261130010321.rcdJpfOG-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261130/20261130010321.rcdJpfOG-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261130010321.rcdJpfOG-lkp@intel.com/

All warnings (new ones prefixed by >>):

   In file included from include/asm-generic/bug.h:31,
                    from arch/sh/include/asm/bug.h:112,
                    from include/linux/bug.h:5,
                    from include/linux/instrumented.h:10,
                    from include/linux/atomic/atomic-instrumented.h:17,
                    from include/linux/atomic.h:82,
                    from include/asm-generic/bitops/atomic.h:5,
                    from arch/sh/include/asm/bitops.h:23,
                    from include/linux/bitops.h:67,
                    from include/linux/log2.h:12,
                    from include/asm-generic/div64.h:55,
                    from ./arch/sh/include/generated/asm/div64.h:1,
                    from include/linux/math.h:6,
                    from include/linux/math64.h:6,
                    from include/linux/time.h:6,
                    from include/linux/videodev2.h:59,
                    from drivers/media/platform/apple/msr/msr-hw.c:11:
   drivers/media/platform/apple/msr/msr-hw.c: In function 'configure_fmt':
>> include/linux/kern_levels.h:5:25: warning: format '%llx' expects argument of type 'long long unsigned int', but argument 5 has type 'dma_addr_t' {aka 'unsigned int'} [-Wformat=]
       5 | #define KERN_SOH        "\001"          /* ASCII Start Of Header */
         |                         ^~~~~~
   include/linux/printk.h:483:25: note: in definition of macro 'printk_index_wrap'
     483 |                 _p_func(_fmt, ##__VA_ARGS__);                           \
         |                         ^~~~
   include/media/v4l2-common.h:58:9: note: in expansion of macro 'printk'
      58 |         printk(level "%s: " fmt, (dev)->name , ## arg)
         |         ^~~~~~
   include/media/v4l2-common.h:74:25: note: in expansion of macro 'v4l2_printk'
      74 |                         v4l2_printk(KERN_DEBUG, dev, fmt , ## arg);     \
         |                         ^~~~~~~~~~~
   include/linux/kern_levels.h:15:25: note: in expansion of macro 'KERN_SOH'
      15 | #define KERN_DEBUG      KERN_SOH "7"    /* debug-level messages */
         |                         ^~~~~~~~
   include/media/v4l2-common.h:74:37: note: in expansion of macro 'KERN_DEBUG'
      74 |                         v4l2_printk(KERN_DEBUG, dev, fmt , ## arg);     \
         |                                     ^~~~~~~~~~
   drivers/media/platform/apple/msr/msr.h:120:9: note: in expansion of macro 'v4l2_dbg'
     120 |         v4l2_dbg(level, debug, &(msr)->v4l2_dev, fmt, ##args)
         |         ^~~~~~~~
   drivers/media/platform/apple/msr/msr-hw.c:145:17: note: in expansion of macro 'msr_dbg'
     145 |                 msr_dbg(2, ctx->msr, "%s[%d] dma:  %12llx\n",
         |                 ^~~~~~~
>> include/linux/kern_levels.h:5:25: warning: format '%llx' expects argument of type 'long long unsigned int', but argument 5 has type 'dma_addr_t' {aka 'unsigned int'} [-Wformat=]
       5 | #define KERN_SOH        "\001"          /* ASCII Start Of Header */
         |                         ^~~~~~
   include/linux/printk.h:483:25: note: in definition of macro 'printk_index_wrap'
     483 |                 _p_func(_fmt, ##__VA_ARGS__);                           \
         |                         ^~~~
   include/media/v4l2-common.h:58:9: note: in expansion of macro 'printk'
      58 |         printk(level "%s: " fmt, (dev)->name , ## arg)
         |         ^~~~~~
   include/media/v4l2-common.h:74:25: note: in expansion of macro 'v4l2_printk'
      74 |                         v4l2_printk(KERN_DEBUG, dev, fmt , ## arg);     \
         |                         ^~~~~~~~~~~
   include/linux/kern_levels.h:15:25: note: in expansion of macro 'KERN_SOH'
      15 | #define KERN_DEBUG      KERN_SOH "7"    /* debug-level messages */
         |                         ^~~~~~~~
   include/media/v4l2-common.h:74:37: note: in expansion of macro 'KERN_DEBUG'
      74 |                         v4l2_printk(KERN_DEBUG, dev, fmt , ## arg);     \
         |                                     ^~~~~~~~~~
   drivers/media/platform/apple/msr/msr.h:120:9: note: in expansion of macro 'v4l2_dbg'
     120 |         v4l2_dbg(level, debug, &(msr)->v4l2_dev, fmt, ##args)
         |         ^~~~~~~~
   drivers/media/platform/apple/msr/msr-hw.c:152:17: note: in expansion of macro 'msr_dbg'
     152 |                 msr_dbg(2, ctx->msr, "%s[%d] meta: %12llx\n",
         |                 ^~~~~~~
--
   In file included from include/asm-generic/bug.h:31,
                    from arch/sh/include/asm/bug.h:112,
                    from include/linux/bug.h:5,
                    from include/linux/instrumented.h:10,
                    from include/linux/atomic/atomic-instrumented.h:17,
                    from include/linux/atomic.h:82,
                    from include/asm-generic/bitops/atomic.h:5,
                    from arch/sh/include/asm/bitops.h:23,
                    from include/linux/bitops.h:67,
                    from include/linux/log2.h:12,
                    from include/asm-generic/div64.h:55,
                    from arch/sh/include/generated/asm/div64.h:1,
                    from include/linux/math.h:6,
                    from include/linux/math64.h:6,
                    from include/linux/time.h:6,
                    from include/linux/videodev2.h:59,
                    from msr-hw.c:11:
   msr-hw.c: In function 'configure_fmt':
>> include/linux/kern_levels.h:5:25: warning: format '%llx' expects argument of type 'long long unsigned int', but argument 5 has type 'dma_addr_t' {aka 'unsigned int'} [-Wformat=]
       5 | #define KERN_SOH        "\001"          /* ASCII Start Of Header */
         |                         ^~~~~~
   include/linux/printk.h:483:25: note: in definition of macro 'printk_index_wrap'
     483 |                 _p_func(_fmt, ##__VA_ARGS__);                           \
         |                         ^~~~
   include/media/v4l2-common.h:58:9: note: in expansion of macro 'printk'
      58 |         printk(level "%s: " fmt, (dev)->name , ## arg)
         |         ^~~~~~
   include/media/v4l2-common.h:74:25: note: in expansion of macro 'v4l2_printk'
      74 |                         v4l2_printk(KERN_DEBUG, dev, fmt , ## arg);     \
         |                         ^~~~~~~~~~~
   include/linux/kern_levels.h:15:25: note: in expansion of macro 'KERN_SOH'
      15 | #define KERN_DEBUG      KERN_SOH "7"    /* debug-level messages */
         |                         ^~~~~~~~
   include/media/v4l2-common.h:74:37: note: in expansion of macro 'KERN_DEBUG'
      74 |                         v4l2_printk(KERN_DEBUG, dev, fmt , ## arg);     \
         |                                     ^~~~~~~~~~
   msr.h:120:9: note: in expansion of macro 'v4l2_dbg'
     120 |         v4l2_dbg(level, debug, &(msr)->v4l2_dev, fmt, ##args)
         |         ^~~~~~~~
   msr-hw.c:145:17: note: in expansion of macro 'msr_dbg'
     145 |                 msr_dbg(2, ctx->msr, "%s[%d] dma:  %12llx\n",
         |                 ^~~~~~~
>> include/linux/kern_levels.h:5:25: warning: format '%llx' expects argument of type 'long long unsigned int', but argument 5 has type 'dma_addr_t' {aka 'unsigned int'} [-Wformat=]
       5 | #define KERN_SOH        "\001"          /* ASCII Start Of Header */
         |                         ^~~~~~
   include/linux/printk.h:483:25: note: in definition of macro 'printk_index_wrap'
     483 |                 _p_func(_fmt, ##__VA_ARGS__);                           \
         |                         ^~~~
   include/media/v4l2-common.h:58:9: note: in expansion of macro 'printk'
      58 |         printk(level "%s: " fmt, (dev)->name , ## arg)
         |         ^~~~~~
   include/media/v4l2-common.h:74:25: note: in expansion of macro 'v4l2_printk'
      74 |                         v4l2_printk(KERN_DEBUG, dev, fmt , ## arg);     \
         |                         ^~~~~~~~~~~
   include/linux/kern_levels.h:15:25: note: in expansion of macro 'KERN_SOH'
      15 | #define KERN_DEBUG      KERN_SOH "7"    /* debug-level messages */
         |                         ^~~~~~~~
   include/media/v4l2-common.h:74:37: note: in expansion of macro 'KERN_DEBUG'
      74 |                         v4l2_printk(KERN_DEBUG, dev, fmt , ## arg);     \
         |                                     ^~~~~~~~~~
   msr.h:120:9: note: in expansion of macro 'v4l2_dbg'
     120 |         v4l2_dbg(level, debug, &(msr)->v4l2_dev, fmt, ##args)
         |         ^~~~~~~~
   msr-hw.c:152:17: note: in expansion of macro 'msr_dbg'
     152 |                 msr_dbg(2, ctx->msr, "%s[%d] meta: %12llx\n",
         |                 ^~~~~~~


vim +5 include/linux/kern_levels.h

314ba3520e513a7 Joe Perches 2012-07-30  4  
04d2c8c83d0e3ac Joe Perches 2012-07-30 @5  #define KERN_SOH	"\001"		/* ASCII Start Of Header */
04d2c8c83d0e3ac Joe Perches 2012-07-30  6  #define KERN_SOH_ASCII	'\001'
04d2c8c83d0e3ac Joe Perches 2012-07-30  7  

:::::: The code at line 5 was first introduced by commit
:::::: 04d2c8c83d0e3ac5f78aeede51babb3236200112 printk: convert the format for KERN_<LEVEL> to a 2 byte pattern

:::::: TO: Joe Perches <joe@perches.com>
:::::: CC: Linus Torvalds <torvalds@linux-foundation.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
