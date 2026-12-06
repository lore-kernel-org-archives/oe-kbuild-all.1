Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556477;
	b=pWCHTrvwSj5gC184NjFM3X7k5u1zMAC5pHh9zjMsv16d6exydQ9/2NyHxe7QMEBV0IOP
	 T9lvvl5dvSfMKo0wuL9bZsNktLHyTGkcG8NyxFiR95p2gEAlodl7ERWOEYaNZWHEnR4w3
	 tkTfJsimygiblN5Tzci+PxvHGKkD9vfYFlqfwGEwtsR7uTTDDHU9khf/UPTZ1od1+bU1m
	 XFL20ikR5drw5gfbJ3RAPP3OqcSl4UYTY9g5wWgcqYAa//Xu2l7wcSHISP0P61sAQLWrD
	 cNq5fIYxXMQdadtDWzpcwaUzKxnGYqmQwMvxaVSY6lWdTpQDohufdlUaIu+k3biSKrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556477;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=wnd3/pLEIoD9+6ou1EQEKjXX2RjTAccFLBbTcObh4xs=;
	b=w9f0y5gP1GrGBHlkex010UG9cuYfC6I5NVw0GhmqjIrKfXHe0zSRKkJ0Qj3/ynbHHTuM
	 2hoQJkkaix3mYowdByRoJ/H+UKGM6sq7z7wib4JsfVs4pWY2+sNfN5bUq9DhxHAB+VFg9
	 cMRCoO2JiQbORmRsRQMIAsxH1MBuhGmw7SPXpDhstSo/3QamrT+X8asYTmkOADISM+NMt
	 zTFbtJ9U1IRGQ6X7/uX5ftGYpkng6e+vISkuGwmrJVSwvzzsar9rlFGx5S4LfVovJhVod
	 v6RzxIKtMXHD9w8lN4j5INggDlIIxanfiaw2/3TZju0FHnnJi22b+5n9JoEeOiI9HZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ltdX2UsI;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6A07606A688
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 11:27:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6A07606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ltdX2UsI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556476; x=1828092476;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=wnd3/pLEIoD9+6ou1EQEKjXX2RjTAccFLBbTcObh4xs=;
  b=ltdX2UsIZGX9/YJ2q3BadXQJVx8mKc9fz/9lLKt3uaf+HIZ8cqJ2PQTF
   GR0H5+2y5USYPOb2aeXqL0wh600KdeGfoa1iuX9ShU6b+T5S0m7m2fvzr
   a1VWOY/qFBuO66hVVH9hWLDhPAl5ONllixcqZBGV/GV+VvnFl+zjmGxPP
   OaPXKm/EcanaWsZgnDqD1/xhIV8SI7JdQzYIVV90SglTU0YrKv44kn4Yf
   YmbiFa56WIwFhML8g87sbndg7qHNi781Lpzz/2J66ZaxLu9ho7kJPSxvt
   gFCqGdrP8NL9msCL24HJSG2bE4LYt0S03l39AyU0fQsXY2XVNt44Y8zpL
   A==;
X-CSE-ConnectionGUID: xicpWVSoQeaQ++1iId12sQ==
X-CSE-MsgGUID: ggqqUCZ1So6Ej7aEl8+aFQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5498633"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5498633"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:27:53 -0800
X-CSE-ConnectionGUID: niqTAIVqR5G5CsjHv+GrCA==
X-CSE-MsgGUID: kNQqyLtOSE+lX51i02W5Tw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14803998"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 06 Dec 2026 03:27:53 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAPH-000000004tj-01l7;
	Sun, 06 Dec 2026 11:27:51 +0000
Date: Sun, 06 Dec 2026 12:27:16 +0100
From: kernel test robot <lkp@intel.com>
To: "Thomas =?utf-8?Q?Wei=C3=9Fschuh"?= <thomas.weissschuh@linutronix.de>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [thomas-weissschuh:b4/vdso-asm-clocksource 5/5]
 drivers/clocksource/hyperv_timer.c:395:9: error: implicit declaration of
 function 'vclocks_set_used'
Message-ID: <20261204090615.jJMeD0NE-lkp@intel.com>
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

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/thomas.weissschuh/linux.git b4/vdso-asm-clocksource
head:   a611ef1068f2973fe37b382aa0c8b02117eb06fb
commit: a611ef1068f2973fe37b382aa0c8b02117eb06fb [5/5] clocksource: Drop inclusion of asm/clocksource.h
config: i386-randconfig-2003-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204090615.jJMeD0NE-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204090615.jJMeD0NE-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204090615.jJMeD0NE-lkp@intel.com/

All errors (new ones prefixed by >>):

   drivers/clocksource/hyperv_timer.c: In function 'hv_cs_enable':
>> drivers/clocksource/hyperv_timer.c:395:9: error: implicit declaration of function 'vclocks_set_used' [-Wimplicit-function-declaration]
     395 |         vclocks_set_used(VDSO_CLOCKMODE_HVCLOCK);
         |         ^~~~~~~~~~~~~~~~


vim +/vclocks_set_used +395 drivers/clocksource/hyperv_timer.c

bcc80dec91ee745b Naman Jain       2024-09-17  391  
3486d2c9be652a31 Vitaly Kuznetsov 2021-05-13  392  #ifdef HAVE_VDSO_CLOCKMODE_HVCLOCK
eec399dd862762b9 Thomas Gleixner  2020-02-07  393  static int hv_cs_enable(struct clocksource *cs)
eec399dd862762b9 Thomas Gleixner  2020-02-07  394  {
e4ab4658f1cff14c Michael Kelley   2021-03-02 @395  	vclocks_set_used(VDSO_CLOCKMODE_HVCLOCK);
eec399dd862762b9 Thomas Gleixner  2020-02-07  396  	return 0;
eec399dd862762b9 Thomas Gleixner  2020-02-07  397  }
e4ab4658f1cff14c Michael Kelley   2021-03-02  398  #endif
eec399dd862762b9 Thomas Gleixner  2020-02-07  399  

:::::: The code at line 395 was first introduced by commit
:::::: e4ab4658f1cff14c82202132f7af2cb5c2741469 clocksource/drivers/hyper-v: Handle vDSO differences inline

:::::: TO: Michael Kelley <mikelley@microsoft.com>
:::::: CC: Wei Liu <wei.liu@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
