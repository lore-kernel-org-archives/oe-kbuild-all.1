Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433022;
	b=Cs3+MxDRE3qDZzvhz7Nuz5Ps7lfGKMSyU6Eot6rLv6VfHvWCfeuontfxMYDsiX1c/5CN
	 iyoGTYJcKOnSNek8pP1Q9Ge93XyjUkqqiU1Os+lg0OJ1oEsLFtZ58uCUXPp7lrfbZ9nUc
	 byjVZyYvTOyRgP70Vv2/CYasBbi0Z2BLUUivS9wOQVq4IfG1P2oaXf3XRDqoaUaJoucjh
	 W0lKBgBqoWzloK6CAo4cv1+4Tw0PGjOZPi5Ze+MMcIEQsISn/AyQcvFVQeQEFSqe65ct4
	 lJCgK5VyQN+2D0RK7HKDYxKLH20EelsaILi/kT468ukn1dxd8mLmwr3FFxhxqxpQ/Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433022;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=faMUyriibVrz2KO8QMfRNu5zIseJ5WU+sLemzEbgfGw=;
	b=RfDYnsi3SqbruLr8LKZdl4KHqIHuIysMHN6DbGTSD9vMiC3Fc1iBYXBGdwIgzFv3kiY6
	 xYE7sCbk9uCBw7IN3pagbSigwG+fUv0zSZsIRY84jEMXuW+pqLDpQzxK3YRszOveHS4Wz
	 u8YPf1dcKq95cjg+Ci1ItTdJglZ5r6zBtZWpIQFbCVwafgbXp4rgqqPiZcR3v7/uvJ5N5
	 h5gNu6BOKVOgZrwYb1dPmkVSFucdZSWkC4t1R/K2/PN+ioON4Lw3c3KbfsifNgbIBZu0m
	 tvwG/B9qWv17Ouo3Z0AaV0ligJpT8mJzoBtegAlsUyNOkqsmpVWqWRtwbbkCzAiOtHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SlIg10sM;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56F06606A322
	for <oe-kbuild-all@lists.linux.dev>; Wed, 16 Dec 2026 14:57:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56F06606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SlIg10sM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797433022; x=1828969022;
  h=date:from:to:cc:subject:message-id;
  bh=faMUyriibVrz2KO8QMfRNu5zIseJ5WU+sLemzEbgfGw=;
  b=SlIg10sM+ZRrFud5bqyxeQlHD1KSblyM16YGDjJeB33kUdn295rC5lz4
   /P4V1jckbOiVNOoQ6XDkXyFMkkpev+3bvLSakiAsuI1mkdwhSpSAd8d6l
   0sEgiBFHu9ASVjYmrrFC50YuRCrZ2jG5lVCNTMa19AhtUA5UH+C643855
   757V+Ple+QD9JOdg7L+4YyYcG7RRf9sKwvdLSXGvBCrhy7dzZ/EsHgfwW
   4EeKxAgITeGc67PfNPU1t3ICXaaWK11H+nGp7wJP8HvvFZERa9PJao1M3
   vWMt4dT32RALrg9QcoKjJlQQ0vFqLy1BqEboJC2dilwPMP20S+Ng/rKOL
   w==;
X-CSE-ConnectionGUID: VeTMnbKESrmX1hrm+ZIkOg==
X-CSE-MsgGUID: LBfEB3CSRGmf88I7P6bfcg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6478661"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6478661"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 06:57:01 -0800
X-CSE-ConnectionGUID: b0u1gIHERR64um0LVwEfdQ==
X-CSE-MsgGUID: WvJzIcVRQYyJsIrVgXeyJw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="19086187"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 16 Dec 2026 06:56:59 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdqR7-000000003mn-1RM7;
	Wed, 16 Dec 2026 14:56:57 +0000
Date: Wed, 16 Dec 2026 15:56:07 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android17-6.18 7/7] Warning:
 drivers/gpu/drm/msm/disp/dpu1/dpu_core_perf.c:41 function parameter
 'mode_clk_rate' not described in 'dpu_core_perf_adjusted_mode_clk'
Message-ID: <20261216154902.lqbJHHxm-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Jessica,

FYI, the error/warning still remains.

tree:   https://android.googlesource.com/kernel/common android17-6.18
head:   7b700d27f15ebee84699f359b9e95df1667126f4
commit: 62b7d68352881609e237b303fa391410ebc583a5 [7/7] drm/msm/dpu: Filter modes based on adjusted mode clock
config: arm64-randconfig-r2304-20261216 (https://download.01.org/0day-ci/archive/20261216/20261216154902.lqbJHHxm-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 9.5.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216154902.lqbJHHxm-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 62b7d6835288 ("drm/msm/dpu: Filter modes based on adjusted mode clock")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216154902.lqbJHHxm-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: drivers/gpu/drm/msm/disp/dpu1/dpu_core_perf.c:41 function parameter 'mode_clk_rate' not described in 'dpu_core_perf_adjusted_mode_clk'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
