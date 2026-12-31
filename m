Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798732604;
	b=ZQjPnO7WGNPkNMF+XcQZ+bqttyiJpXEqAqmyUU/x2ky/KRxJeOgZtHiDKjFg0H/zpwDy
	 XEDnRBSuRvkh+KTaLkqA7iQXHajILIeN1UopG7nHWr6SO4pGrdkjyz8BQYGrFisCnjWxI
	 EfXvWNgm/JZM7krXGsqAodhviFnElACXiC/Q7J6Phh2ZSf+ygQVrS0bMOeydZK6Ax1/33
	 cTwt+XolBo8yamREMrwHdig/ELxQqx1u57nAiukcrBLz9kdSnW8fzRns5CE5659w/rvVh
	 WP5lqu2vFUwSuuHEJ08XyKRsWRp1sfniNCQcAUkoWlsIUO/ACK7SOVDeB09AvclQkqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798732604;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=i8YPCwCX2vecOimio4h9fxaB6oCw36H8dv6yaVZbumM=;
	b=0lhLHL2jVfsLRrQTBDqHh7VC+Wj1E09bP37fA7KTx3RXx9h4oyO/XpSh9XzbjcE+w89/
	 cc70uSgBQm2lrkEXMDJhtURRhL2lSYShpikFYccZ0Hp5k4JAc5puTBD4/H0wKcCDVfhwG
	 gBrc+Hpg0T3Tq5IQBEI/dAcEByeOzDZqP7vi9RSfPB+MQ8H5UoYn/9X+Pliu7x+bptNTk
	 mJbOxkaLX7jFewRfo0dCi5TbpTrEiHp3iXoCPUbD4K3CVLsGJRQjngUDECeAV3H7AD560
	 eQgQIremHWvNYQlO7lba8Q6arSv593d9C4C4ByvrYoXDylyQ9fAKIX2mNBcvOb4rUGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FwEZLIw7;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0DAA606A31F
	for <oe-kbuild-all@lists.linux.dev>; Thu, 31 Dec 2026 15:56:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0DAA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FwEZLIw7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798732602; x=1830268602;
  h=date:from:to:cc:subject:message-id;
  bh=i8YPCwCX2vecOimio4h9fxaB6oCw36H8dv6yaVZbumM=;
  b=FwEZLIw7tv08fGgOg13MeCjWAheHpnUkcHxv1PZEBLyb6A6LhoBS/0PJ
   qQKRiigF3NDRJ90hPbFuY1GK9Xk19rXn4oeQd4nuMKE8LuQNsTv6IjXAA
   eXH6/LbQo79hcAFX/moebMV+rpPMP4lx9j1aPZREdOM1eNSp4M1uHo7tN
   eOaM+Q4b0h5McS7lbJc6yH45jPgPnu0gCgjVo5nyXEQFefO8ZOT8tts7O
   hhN+b4TmWeXs4RnKqcHXiI2qWjo+ZPX5GesmjANLUhmYZOqx4ex7rYooN
   PQDsrj4uTCZxgj6OO2CQGJiCs5WYUCBAO5LNFopRXhe24Qk1MMwzWOQxv
   g==;
X-CSE-ConnectionGUID: PNwlKmhVSG6LTY4d5MMQHw==
X-CSE-MsgGUID: 0ycXG9PtQhelOAo41kaXxg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7636115"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7636115"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 07:56:42 -0800
X-CSE-ConnectionGUID: 4TRmqy32R8+m+dbjbE7MdQ==
X-CSE-MsgGUID: 7Om6t29sTgSOKlbUA/ccXg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="20772618"
Received: from lkp-server01.sh.intel.com (HELO 037ba506300c) ([10.239.97.150])
  by orviesa008.jf.intel.com with ESMTP; 31 Dec 2026 07:56:40 -0800
Received: from kbuild by 037ba506300c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjIW6-0000000025n-1I41;
	Thu, 31 Dec 2026 15:56:38 +0000
Date: Thu, 31 Dec 2026 23:55:57 +0800
From: kernel test robot <lkp@intel.com>
To: Frank Wunderlich <frank-w@public-files.de>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [frank-w-bpi-r2-4.14:7.4-main 193/204] cc1: error:
 arch/arm/mach-mt7623//dct/dct: No such file or directory
Message-ID: <20261231234742.nW8GbuRt-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/frank-w/BPI-R2-4.14 7.4-main
head:   4a7e71a3f182ed68eb47936b698c5d3dad78b0ce
commit: 77a8445e2c3cc936f98ea17add14f8a97075d878 [193/204] mt6625l: add ported consys driver
config: arm-allyesconfig (https://download.01.org/0day-ci/archive/20261231/20261231234742.nW8GbuRt-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261231/20261231234742.nW8GbuRt-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231234742.nW8GbuRt-lkp@intel.com/

All errors (new ones prefixed by >>):

>> cc1: error: arch/arm/mach-mt7623//dct/dct: No such file or directory [-Werror=missing-include-dirs]
   In file included from drivers/misc/mediatek/connectivity/common/common_detect/wmt_gpio.c:15:
>> drivers/misc/mediatek/connectivity/common/common_detect/wmt_gpio.h:19:10: fatal error: linux/of_gpio.h: No such file or directory
      19 | #include <linux/of_gpio.h>
         |          ^~~~~~~~~~~~~~~~~
   compilation terminated.
   cc1: all warnings being treated as errors
--
>> cc1: error: arch/arm/mach-mt7623//dct/dct: No such file or directory [-Werror=missing-include-dirs]
   cc1: all warnings being treated as errors

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
