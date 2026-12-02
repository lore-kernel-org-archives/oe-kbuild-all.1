Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796238805;
	b=HdJUT+DycfMcaislgVk0pxW0HjmZD22w1gfgpmRNBHrpauNz3+g31YrtBITEE3fsa00h
	 e7w5TgFXifZuK2MB2J9FftArFqy+nK8tL0inI7ds48o3hOYSWeFOZ9KC4GnteQK2tHHe9
	 Ys3YKFYrxbugPEsdCZVL0YZm27iUd/kXwyO7nR9QTBpl64OqOM2TrpmSfOrgKP8kGImnD
	 MDBFn+JaW3D9bnoAHyKfAWiADqY0MhEEsrIkyG0upiRMhesacHhnxiXZWoDptD4NIcHZI
	 C6SZmHzrANQDOJLCO9+ayB3cMajHxiqiXAge1pmjq24CNF76PAgjccqxf1xQWWWjRmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238805;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=8GV5fy8Vqr+CVbppD+OMbf8SbBorr/Us8y55Y30dqGs=;
	b=MtdzTwmLtY0ILz4g64EiQM5ocSj1BrWWVUomspycZmFbjV90XL3ZeP+UqJSDKFP8DLVN
	 acXqMaRKCbdKFpJ93Lw3UIDZzeS7wddvLXLl6JY1oDxwIIfyRi7eYFBA7gOxAh8uLpQVP
	 HW2T5nyvzP+SeqqPKyaVjEcjf97++v/egZTncgqv/Pmb0WATtLCstQnBwZhtcXm7o+Q1z
	 y1plisNWGKIjP6sqVfky5UYDa1fy44FWllWOJ7x6OBkNZOhw+A5ZUJdpeu1A46riNeTmq
	 W9UTz0AVGB5egkPK3AlaCsmeXaZp8VgM2Juk4lCvqddHkt7LxFGxJ8SaAA+iK6PgTcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AvwEws2T;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91E79606A32C
	for <oe-kbuild-all@lists.linux.dev>; Wed,  2 Dec 2026 19:13:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91E79606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AvwEws2T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796238805; x=1827774805;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=8GV5fy8Vqr+CVbppD+OMbf8SbBorr/Us8y55Y30dqGs=;
  b=AvwEws2ToxZwKUCyPvaPxbKe3AXvGQ8gSH5WRPvhlriSn98Jpee7Bxob
   MLFz1PaVIt3lwRKiiNXzf/x9XxLyM6bC6oPlRQTN24ddNDhW9whDpOgHa
   iNIluh4F6q7nlnlptkRwKmbkAdx5y1Jgnvxnz5G9pG4ckrPNOJlryyrnk
   zS9DsMui029X3DYU2+bTO1gaCsHYCEGud/g6VrH/WaylkPwrBdBQGftRf
   ULYLwfinPlA7AhjP59q8RmHkfLwtuh6JSfZi1n4kOGdeuP09XmN4ycM+S
   jNvVDfsskbnCObZambBlHMnZPX+XUYhPmx5CIgNuG0fhmTjzNctIbG/gc
   g==;
X-CSE-ConnectionGUID: JaW52sTwTQGzTmlXUiTSfg==
X-CSE-MsgGUID: 5YykRiZQSACJp+mddFG0bw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5193324"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5193324"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 11:13:24 -0800
X-CSE-ConnectionGUID: MCyRAugKS3qaCjaqqVFObg==
X-CSE-MsgGUID: W5Dg+EBFTpa22ty105GPKg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13469186"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 02 Dec 2026 11:13:23 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYplY-0000000039s-2BwZ;
	Wed, 02 Dec 2026 19:13:20 +0000
Date: Wed, 02 Dec 2026 20:13:06 +0100
From: kernel test robot <lkp@intel.com>
To: "Thomas =?utf-8?Q?Wei=C3=9Fschuh"?= <linux@weissschuh.net>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [thomas-weissschuh:b4/vdso-no-fallback 11/14]
 arch/riscv/kernel/vdso/vgettimeofday.c:25:16: error: implicit declaration of
 function '__cvdso_clock_getres'; did you mean '__vdso_clock_getres'?
Message-ID: <20261202201243.ahCxmpyo-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/thomas.weissschuh/linux.git b4/vdso-no-fallback
head:   e7585172d6d3d2531251aa75b9e9d84b1634d58d
commit: a0f17d0fecca3ef7c9fd8cf0f0240027d1cf5733 [11/14] riscv
config: riscv-randconfig-2002-20261202 (https://download.01.org/0day-ci/archive/20261202/20261202201243.ahCxmpyo-lkp@intel.com/config)
compiler: riscv64-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202201243.ahCxmpyo-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261202201243.ahCxmpyo-lkp@intel.com/

All errors (new ones prefixed by >>):

   arch/riscv/kernel/vdso/vgettimeofday.c: In function '__vdso_clock_getres':
>> arch/riscv/kernel/vdso/vgettimeofday.c:25:16: error: implicit declaration of function '__cvdso_clock_getres'; did you mean '__vdso_clock_getres'? [-Wimplicit-function-declaration]
      25 |         return __cvdso_clock_getres(clock_id, res);
         |                ^~~~~~~~~~~~~~~~~~~~
         |                __vdso_clock_getres
   make[3]: *** [scripts/Makefile.build:290: arch/riscv/kernel/vdso/vgettimeofday.o] Error 1 shuffle=3912392831
   make[3]: Target 'include/generated/vdso-offsets.h' not remade because of errors.
   make[2]: *** [arch/riscv/Makefile:156: vdso_prepare] Error 2 shuffle=3912392831
   make[2]: Target 'prepare' not remade because of errors.
   make[1]: *** [Makefile:248: __sub-make] Error 2 shuffle=3912392831
   make[1]: Target 'prepare' not remade because of errors.
   make: *** [Makefile:248: __sub-make] Error 2 shuffle=3912392831
   make: Target 'prepare' not remade because of errors.


vim +25 arch/riscv/kernel/vdso/vgettimeofday.c

ad5d1122b82fbd6a Vincent Chen 2020-06-09  22  
ad5d1122b82fbd6a Vincent Chen 2020-06-09  23  int __vdso_clock_getres(clockid_t clock_id, struct __kernel_timespec *res)
ad5d1122b82fbd6a Vincent Chen 2020-06-09  24  {
ad5d1122b82fbd6a Vincent Chen 2020-06-09 @25  	return __cvdso_clock_getres(clock_id, res);

:::::: The code at line 25 was first introduced by commit
:::::: ad5d1122b82fbd6a816d1b9d26ee01a6dbc2d757 riscv: use vDSO common flow to reduce the latency of the time-related functions

:::::: TO: Vincent Chen <vincent.chen@sifive.com>
:::::: CC: Palmer Dabbelt <palmerdabbelt@google.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
