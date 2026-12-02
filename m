Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796240997;
	b=TflDqjYz0HAoX3H1cHD0WNuD+qZPArrEApTonXq5XRokkZ5KLBYVHgAm1MOZKYZ1f+MB
	 NfxofPMLGBfiDzK/8KscHFBNnFl2VFYJY5rLenhZ1guMXNKk5bzU+ncchWmcZknq6WwCh
	 cR+GGilN8lIErHPuPY8jglKFplWt38YWTbKgOebJIX+36inorouLlt6IrSntFzsmVTTyO
	 f2BJeBXuy2+mykNtGERxqrDWjicTik2Cupiwd6SPBTnnwz0Cv//tOLPKN03MnzlgYABb1
	 SVcuERHYW7bvuf3whz9l8FQm+iJPbU0V2ea9Kt8LUYTQ3Evbxb3iBwTDApFvPqFOmfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240997;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=PBrX3Ls6pbg4DTQfUPUS6rwGGEn87XbGhytGEBY36Gc=;
	b=xV6q+NvOaCpdkbbyxh/7+wOufz442kw+egXlBPEHz9+oXTwHtIAYNEOYyfG43g22rWsK
	 Fcoz1UdS7C0uPdS8tSj4Fp3dLCml11+y6DkK3ilxnrSW3aLIDqai7yZgX5Ltc2nbeNI2p
	 2th1aIxSiCj7nxhEda+w/1wjm600WbYE3TySPZXxiBv/9poS8j+RLF/tFELcL3jnzFg+L
	 DFAX262PuriyJxu3rgZK2QYnSh0Y/TmRlkG6j9ie4xjAyuqEJh7iY8B9C08r8ZAbc/1S3
	 YIfWE3KuAzXX2sIaC26flDeW/6ZSKTqlCgAYG2wnfTOT80uile95hb7kgGFjYeBfBnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OJrSytZR;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69EEE606A322
	for <oe-kbuild-all@lists.linux.dev>; Wed,  2 Dec 2026 19:49:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69EEE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OJrSytZR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796240997; x=1827776997;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=PBrX3Ls6pbg4DTQfUPUS6rwGGEn87XbGhytGEBY36Gc=;
  b=OJrSytZRHctOH0zB0Ox5VJqsxmGYPdXxt0ZLcjejxjWeYlxrWB/5AXg/
   8Atc08uGuRNPt3y6BV8sgty2evnjsHO3JIjQAJlVXq2DOUQ6lMffA/pFE
   bD/CwxQYM/eCO7EMCJH4vVpuCnJ51FjNJk29De5DTVmgDCevtRdr38P35
   ro3VT9pEfbF9dks1erYztd5WWHo9ndR3JNsUW7UEs+RkkwQFaj/tp8mP3
   tVhad7IJZJlufJ2e9TGFqx/1god0WYkSrQ1mdhf9Mhk1DWdIMPrhyaizW
   OgbyfddMWYBa1t4nRWNKlZkSElyRA3NBc8Go5KB/SxhhGPh1griuXVPxI
   g==;
X-CSE-ConnectionGUID: sJj0KIbjQ/KlarMP77UQmQ==
X-CSE-MsgGUID: afFDJ2KVQSORojz+mLjF8g==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5220463"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5220463"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 11:24:25 -0800
X-CSE-ConnectionGUID: Urlef3wIRNSvpA8fGnKYMA==
X-CSE-MsgGUID: AJR/WWtXQgaMlRf7xXcw7g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13707522"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 02 Dec 2026 11:24:23 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYpwC-000000003AA-32Qi;
	Wed, 02 Dec 2026 19:24:20 +0000
Date: Wed, 02 Dec 2026 20:23:40 +0100
From: kernel test robot <lkp@intel.com>
To: "Thomas =?utf-8?Q?Wei=C3=9Fschuh"?= <linux@weissschuh.net>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [thomas-weissschuh:b4/vdso-no-fallback 12/14]
 arch/s390/kernel/vdso/vdso_generic.c:18:16: error: implicit declaration of
 function '__cvdso_clock_getres'; did you mean '__cvdso_clock_gettime'?
Message-ID: <20261202201318.ZFCQCkQs-lkp@intel.com>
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
commit: 7934ed68df752c047bee0ace215821ec2c2c535c [12/14] s390
config: s390-randconfig-2000-20261202 (https://download.01.org/0day-ci/archive/20261202/20261202201318.ZFCQCkQs-lkp@intel.com/config)
compiler: s390-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202201318.ZFCQCkQs-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261202201318.ZFCQCkQs-lkp@intel.com/

All errors (new ones prefixed by >>):

   arch/s390/kernel/vdso/vdso_generic.c: In function '__s390_vdso_clock_getres':
>> arch/s390/kernel/vdso/vdso_generic.c:18:16: error: implicit declaration of function '__cvdso_clock_getres'; did you mean '__cvdso_clock_gettime'? [-Wimplicit-function-declaration]
      18 |         return __cvdso_clock_getres(clock, ts);
         |                ^~~~~~~~~~~~~~~~~~~~
         |                __cvdso_clock_gettime
   make[3]: *** [arch/s390/kernel/vdso/Makefile:64: arch/s390/kernel/vdso/vdso_generic.o] Error 1 shuffle=82861643
   make[3]: Target 'include/generated/vdso-offsets.h' not remade because of errors.
   make[2]: *** [arch/s390/Makefile:159: vdso_prepare] Error 2 shuffle=82861643
   make[2]: Target 'prepare' not remade because of errors.
   make[1]: *** [Makefile:248: __sub-make] Error 2 shuffle=82861643
   make[1]: Target 'prepare' not remade because of errors.
   make: *** [Makefile:248: __sub-make] Error 2 shuffle=82861643
   make: Target 'prepare' not remade because of errors.


vim +18 arch/s390/kernel/vdso/vdso_generic.c

4bff8cb5450287e arch/s390/kernel/vdso64/vdso64_generic.c Sven Schnelle 2020-04-28  15  
4bff8cb5450287e arch/s390/kernel/vdso64/vdso64_generic.c Sven Schnelle 2020-04-28  16  int __s390_vdso_clock_getres(clockid_t clock, struct __kernel_timespec *ts)
4bff8cb5450287e arch/s390/kernel/vdso64/vdso64_generic.c Sven Schnelle 2020-04-28  17  {
4bff8cb5450287e arch/s390/kernel/vdso64/vdso64_generic.c Sven Schnelle 2020-04-28 @18  	return __cvdso_clock_getres(clock, ts);

:::::: The code at line 18 was first introduced by commit
:::::: 4bff8cb5450287e246d365b719148b2d9364c292 s390: convert to GENERIC_VDSO

:::::: TO: Sven Schnelle <svens@linux.ibm.com>
:::::: CC: Vasily Gorbik <gor@linux.ibm.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
