Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796297764;
	b=zvrUzTT4ZxyfVM/3Ae47vWp8PuJPoW2ZpqjZCfDotVZ6xPrhZeJCou614LDsed09DP2E
	 3yhCXmbGx7zzA9HmN0DkiU6uDsAZZ5xB3NiyguDkJVMPzCs8N9O2aFLEeNDdqXZ/6pdwR
	 Jy9+LC95KWkUx6JeU25TqNtE1UZcqkZZdxnLIJAaCF+N7pPiVeoR/H1YwWZNUMggE1j+A
	 /aN/7VRC014buaGB0bpJDwlDY38Wv7KQ2qupbOcHA6J91lP2p4/L4Y0uHVQ/qVXh/tLBZ
	 8WiIcCh+CGjUTsERXP+A7G7KKSi2mQ4rJf61aV0WViCskXmNKPFIRA3JKD5n/2q1dOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297764;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=hmEsmd2X56fQgiHRGT2fuTGYO46FBPpszMSTCPvSePs=;
	b=G5AD2StuxZNi80IN2Mxxk/79Fj36YLI5Y8q9NwDP8bA32W0tXXTdPN3R2pNL4x/OU7NE
	 VFZpfApdQ3KwiiajYBLa4rKBGbBgm4te9BSAnNS1jJP9lQUbtqzt4ZVNduK6Re9pA/q/2
	 mK8O4WTDQEdI+lTJ9aiR7ep+F9Ye1sSRX8dyw/vHpFeyEvo1gD2P566V5O5Dua7cwj/eS
	 Cr8CKL9SywYRBA9JS1W7/q4UZ7Gwh8tqwhSfL9g2nmiIM3ruVI8fp3QtsMIIBuRRUORYg
	 bRy6jEKv0IH7p6B5AFWOSxX4B4hL+aje6hQ+xU0ssO7xGmyWgGC2xYu+9krqMGzC1Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lqUk88kb;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C960606A33A
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 11:36:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C960606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lqUk88kb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796297763; x=1827833763;
  h=date:from:to:cc:subject:message-id;
  bh=hmEsmd2X56fQgiHRGT2fuTGYO46FBPpszMSTCPvSePs=;
  b=lqUk88kbaa+MIi5pTIthFr9hWLBXoDFwkKnIAN5NRZ5bjE/xywMhpOf2
   ixAjDD+kVWiAPKvxj3SjbToL9jggsMINq7P9ChAFjxAM59qV5gtv9jgY+
   ybPC4Msy4PkAkyv6A51NTnJDLqtLqbb4RRSHyoSHQVCQGYgR3Pcnh6Lre
   HUvZt3uhR0DVdjkY+IwNA+y3bbhRGiTarIY/lG4ZAuCgfir8dv0G77bc7
   DAE0GTM9TLN1xNaq4ypveT0Sbm6PoCCTgoTm/D0inI6ZMt+zZgF11fwGm
   dINuIRjFsQ3+Qx7O3Nleg4u30uVzxWoZQ8sJi8CS+QyMjh1VC6bwP4h8W
   Q==;
X-CSE-ConnectionGUID: 8Ut9aXErQpmRA42w8UZQSw==
X-CSE-MsgGUID: cj4R0G5iSbe41sdSAMedCQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5259964"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5259964"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 03:36:02 -0800
X-CSE-ConnectionGUID: kxf2WYerTJaRgkG2fDpi7Q==
X-CSE-MsgGUID: pjch+bzuQe6cvsAx/qJcYA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13774848"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 03 Dec 2026 03:36:01 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ56U-000000003iH-25Ny;
	Thu, 03 Dec 2026 11:35:58 +0000
Date: Thu, 03 Dec 2026 12:35:18 +0100
From: kernel test robot <lkp@intel.com>
To: Teguh Sobirin <teguh@sobir.in>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Aaron Kling <webgeek1234@gmail.com>
Subject: drivers/gpu/drm/panel/panel-chipone-icna35xx.c:406:9:
 sparse: sparse: Initializer entry defined twice
Message-ID: <20261203123141.DZlJZxw3-lkp@intel.com>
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
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: f747473a838ecc25e842e3c60ea95a5175be932e drm/panel: Add panel driver for Chipone ICNA35XX based panels
date:   6 months ago
config: csky-randconfig-r2311-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203123141.DZlJZxw3-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 10.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203123141.DZlJZxw3-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: f747473a838e ("drm/panel: Add panel driver for Chipone ICNA35XX based panels")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203123141.DZlJZxw3-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/panel/panel-chipone-icna35xx.c:406:9: sparse: sparse: Initializer entry defined twice
   drivers/gpu/drm/panel/panel-chipone-icna35xx.c:407:9: sparse:   also defined here

vim +406 drivers/gpu/drm/panel/panel-chipone-icna35xx.c

   401	
   402	static const struct of_device_id icna35xx_of_match[] = {
   403		{ .compatible = "ayaneo,pocketds-panel-top", .data = &odin2portal_desc },
   404		{ .compatible = "ayntec,odin2portal-panel", .data = &odin2portal_desc },
   405		{ .compatible = "ayntec,odin3-panel", .data = &thor_top_desc },
 > 406		{ .compatible = "ayntec,thor-panel-top", .data = &thor_top_desc },
   407		{ /* sentinel */ }
   408	};
   409	MODULE_DEVICE_TABLE(of, icna35xx_of_match);
   410	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
