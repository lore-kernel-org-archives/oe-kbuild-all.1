Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796257417;
	b=vplOrf+dvgb+wSPjkJak2Y85rTwgTGBN40CQbcoJEbNaiIqtl3w42h8m38MrbKifCZrz
	 IKZGtc7PTrpuv51PqR3bjxKIEkcqRQXRbQmTp8oukAd1FmZcv4fX/9Fqw5UOImLwmiv+m
	 skbq0/8rr6aMxAMPtFFmP3POxT+3jQBFkjBjOhHOIhuzHAHXmvcUtLXEvubivV3MA2H7N
	 TJ1Qm14qiTreJbtWdjhFI+FgGKu9nqHzzUxY0ajFjp9LU5wR/y9i8i2ZSOoGlHjDrzEX3
	 /xITZUt1ujYmy87bPxQp0iwKgPTHtuPAlWogpuxnTCIt9wUz/8jYigO9qNdJ76WTI0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796257417;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=yo9HHUGE2m1Ef63YkFs/ro2SsUBSMXTKNJC61qA0LK8=;
	b=oPcft4aefKZ0wPy3VISyC+y0xJNCtu6ZrOT5B+5mvfWylN6tT+uquJ5K3oIEHVIhs7ue
	 qyRR3ckMrW1MDTaWnmHL/1sel8UrkLZ0u3jaQUlsQ5DRKk0bn0wm4xYWH1kbmewz5K90M
	 rE0eLHA+MgD3bnNDiHFbl4a0x+IjY0LqyIS5CrWtONXIGYDDh1mqq4+3C52B639g6vCoX
	 LtbNE0eT1LB09LszA13QVeiju1a8Dy8eOBwvRm/ifgNusDnJLX1lxvVuHCnUth03Ymp25
	 f3JTnfbNxJJfnuZ6hkOjafMvw6DWtYUX4PCxsMTPqQMIS9oe9Eze7KVCT5tOlE8pImQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ateSaarv;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E4F7606A32C
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 00:23:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E4F7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ateSaarv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796257416; x=1827793416;
  h=date:from:to:cc:subject:message-id;
  bh=yo9HHUGE2m1Ef63YkFs/ro2SsUBSMXTKNJC61qA0LK8=;
  b=ateSaarvxPM/xChkkSYyAWUDw8LX6slYAeSjQj8Vm0/LiX3Q3wc32tjQ
   gR4uKJnacXiTlbXfHaxBRHmf6XMCTvVxnJb2NEmtFf5r0y72cqPjtqzKh
   g70nXLiDlLl3ddbVQbTOtiDFeTW2MZLevdlmWl7nJg+QsFQ0vVe8dWalC
   4QByrWe80v0/4uNpP+IuuxkIuoZALibd1RCt2h5FA4Ybzaki7ONDYLkLZ
   ih1zTjCELXFITsmsU1irx8IKCDCEhJ4+MM8wkuVH/NG6wQIkt7uZ77Szw
   rOOweCUGKHbyNGt37pwofrEyZEHYTb6VHna3tO2r0eUIFEkJRDGjpajhj
   A==;
X-CSE-ConnectionGUID: R6s3IxxKT2iG/CU4Bfx7bA==
X-CSE-MsgGUID: AKGAiRSAQeKGgW1WCgafAA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5110597"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5110597"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 16:23:36 -0800
X-CSE-ConnectionGUID: ruNZ1tJFQnWZKvBONULa3w==
X-CSE-MsgGUID: Rd/UMdxtQMKwgvMHaKHwtQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13491026"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 02 Dec 2026 16:23:35 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYubk-000000003LU-41Q0;
	Thu, 03 Dec 2026 00:23:32 +0000
Date: Thu, 03 Dec 2026 01:23:29 +0100
From: kernel test robot <lkp@intel.com>
To: Arnd Bergmann <arnd@arndb.de>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [linux-next:master 4221/14229]
 arch/arm/mach-pxa/pxa27x.c:273:5-8: Unneeded variable: "ret". Return "0" on
 line 284
Message-ID: <20261203012233.Sum24OgN-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   799dd936553182df5770dde7f38d94c8337df75a
commit: 71a0ba7b39ad4882141bd01d8e526ffbc6995610 [4221/14229] ARM: remove legacy pxa board files
config: arm-randconfig-r2105-20261202 (https://download.01.org/0day-ci/archive/20261203/20261203012233.Sum24OgN-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 31d2179357f4fa69013af12b6480307c9ce750d4)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203012233.Sum24OgN-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> arch/arm/mach-pxa/pxa27x.c:273:5-8: Unneeded variable: "ret". Return "0" on line 284

vim +273 arch/arm/mach-pxa/pxa27x.c

851982c1b6ca18 Marek Vasut       2010-10-11  270  
^1da177e4c3f41 Linus Torvalds    2005-04-16  271  static int __init pxa27x_init(void)
^1da177e4c3f41 Linus Torvalds    2005-04-16  272  {
2eaa03b5bebd1e Rafael J. Wysocki 2011-04-22 @273  	int ret = 0;
c016550490687c eric miao         2008-01-28  274  
e176bb05fec4c0 Russell King      2007-05-15  275  	if (cpu_is_pxa27x()) {
e86bd43bcfc579 Arnd Bergmann     2019-09-08  276  		pxa_register_wdt(RCSR);
04fef228fb00dd Eric Miao         2008-07-29  277  
711be5ccfe9a02 Eric Miao         2007-07-18  278  		pxa27x_init_pm();
f79299ca85f6f8 eric miao         2008-01-02  279  
a97fbc3ee3e2a5 Thierry Reding    2025-10-29  280  		register_syscore(&pxa_irq_syscore);
a97fbc3ee3e2a5 Thierry Reding    2025-10-29  281  		register_syscore(&pxa2xx_mfp_syscore);
e176bb05fec4c0 Russell King      2007-05-15  282  	}
c016550490687c eric miao         2008-01-28  283  
e176bb05fec4c0 Russell King      2007-05-15 @284  	return ret;
^1da177e4c3f41 Linus Torvalds    2005-04-16  285  }
^1da177e4c3f41 Linus Torvalds    2005-04-16  286  

:::::: The code at line 273 was first introduced by commit
:::::: 2eaa03b5bebd1e80014f780d7bf27c3e66daefd6 ARM / PXA: Use struct syscore_ops for "core" power management

:::::: TO: Rafael J. Wysocki <rjw@sisk.pl>
:::::: CC: Rafael J. Wysocki <rjw@sisk.pl>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
