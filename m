Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798727956;
	b=mKOvPIoURYzpJDI98XJe1ZXd4l9LtQM3M1KgeqOQ2M0QwFHauT385fDBM9PdcfoSf65A
	 VsgR9hQW5oi86E9VC6DrU851MimIpeBXShpetvhrqW4SucgIIfTJ+JcNNY6JmD8/X72Hf
	 64RY5NIY1/ZYOfTQ2nfR7H8JEcnUnQfbJk685cMyXvF4zAjFQfmHm7XhUPCE/9QJIyD/F
	 Ybp+Q5fQfyp1JQxn9ZzD2VHo+fpaK0L25aSPjAoQqfz3pFGIl8MvtpbtQM2fsUlSheV6S
	 lRa/0ArgBQbd2Atdeii/Wn/VrsB+HPq2dw2mO1ZzFOKgxA6fi5GxZmsTmV5pDk05aeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798727956;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Al3p0iv2bgGPTnn6BWUhp0TN8jHHzfBXkJvXEIko05Y=;
	b=njMpN0Q4SAGnffLB6inHkZ+/dFwYcMZgT3XS/QTfBpTe5hhZW1VIeiHEPWS+n0SX9j5u
	 Hut5OTUu+XMS40mBrIVBgdQkQ6mJQny/MQ0D9JDsFgBVdw+1UgTFGKaiTfvnPGixk+voC
	 XHalBgdT7punQY1SyR0UMysRHwmfvqu0d4kwZyCY+BycAowmH0Pko2UZZjYDPL6/YJqK9
	 s5KVOPUNGMy1S/KfE3PMLWsQ1y7zio2H3P5S/M1w19z8R+aeZ/dLMqjISrrnOS5Wg0aYC
	 x0LNZDiOhkjhtcijmzFrY2HiYTh16/dz/UK5Ab/XA0IIF0YTRhiqbs+ffwUMAJ77f1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TXnMicSN;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAC03606A683
	for <oe-kbuild-all@lists.linux.dev>; Thu, 31 Dec 2026 14:39:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAC03606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TXnMicSN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798727955; x=1830263955;
  h=date:from:to:cc:subject:message-id;
  bh=Al3p0iv2bgGPTnn6BWUhp0TN8jHHzfBXkJvXEIko05Y=;
  b=TXnMicSNaGq+rxngr1TEexvWTZl9aNBmSg+BH1hCKkSxKdYxlZz9/TJ+
   aqRwAQdRL9eMd/uBUzPcjkbevyqDAGl+pE9QpckiT5h4v63ZHXEJ/S0Yb
   9m9hgOLSS5FsSv4Q/3PBoH7mB0rKRjSTfVyEDQWpwHFcbOxTdHzUEqoR2
   WaKkfUWPZsMPR78yQB6iONb32Av+vDeL/6z/3SFQMRgrIi8nR2/sLKup7
   uwaquaS0+1A5f4ImEBSKkJ2RdNbAwTi7Bn8LtUqPckuZD8q2NJ6ffPmWJ
   pg7cZ6Q4anwk1BJKhSndWl4kT+ijjNaCun5i/i98pv+asLZZZdM6l7KDU
   g==;
X-CSE-ConnectionGUID: uneNUSGtSKCKHtKAWVzOlg==
X-CSE-MsgGUID: cNPti8lFQ1qw4ksPSTbZLA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7645842"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7645842"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 06:39:14 -0800
X-CSE-ConnectionGUID: zE69fYlwQqGxNjdx0Gq3eA==
X-CSE-MsgGUID: qyXTpIqnTiiLFPa7UZZi2w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="20654960"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 31 Dec 2026 06:39:12 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjHJ8-000000000Tt-37NG;
	Thu, 31 Dec 2026 14:39:10 +0000
Date: Thu, 31 Dec 2026 15:38:32 +0100
From: kernel test robot <lkp@intel.com>
To: Shawn Lin <shawn.lin@rock-chips.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Ulf Hansson <ulfh@kernel.org>
Subject: drivers/mmc/host/dw_mmc.c:97:1-20: dw_mci_wd_arm() asserts
 &host->irq_lock is held but lacks __must_hold(&host->irq_lock) or
 __must_hold_shared(&host->irq_lock)
Message-ID: <20261231153153.PQVBikkS-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Shawn,

FYI, the error/warning was bisected to this commit, please ignore it if it's irrelevant.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   f69035c81d74357401522b7e4275fa6d7f482a85
commit: ce0043b9a302876cbef06c1d82811899df1e4699 mmc: dw_mmc: add central watchdog and convert CTO onto it
date:   4 months ago
config: sparc64-randconfig-r2102-20261231 (https://download.01.org/0day-ci/archive/20261231/20261231153153.PQVBikkS-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb355030bceb5b8d6740700b9202e2f3864d9a0)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: ce0043b9a302 ("mmc: dw_mmc: add central watchdog and convert CTO onto it")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231153153.PQVBikkS-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/mmc/host/dw_mmc.c:97:1-20: dw_mci_wd_arm() asserts &host->irq_lock is held but lacks __must_hold(&host->irq_lock) or __must_hold_shared(&host->irq_lock)

vim +97 drivers/mmc/host/dw_mmc.c

    85	
    86	/*
    87	 * Arm a new watch for @events valid while host->state is one of @states,
    88	 * expiring after @ms milliseconds.  @already lists bits whose delivery
    89	 * makes the watch pointless before it is even armed: arming is skipped
    90	 * when any of them has been posted concurrently.  Must be called with
    91	 * irq_lock held.
    92	 */
    93	static void dw_mci_wd_arm(struct dw_mci *host, unsigned long ms,
    94				  unsigned long already, unsigned long events,
    95				  unsigned long states)
    96	{
  > 97		lockdep_assert_held(&host->irq_lock);
    98	
    99		if (host->pending_events & already) {
   100			/*
   101			 * The event was delivered concurrently; no need for a
   102			 * watch anymore.
   103			 */
   104			host->wd_events = 0;
   105			hrtimer_try_to_cancel(&host->wd_timer);
   106			return;
   107		}
   108	
   109		host->wd_events = events;
   110		host->wd_states = states;
   111		hrtimer_start(&host->wd_timer, ms_to_ktime(ms), HRTIMER_MODE_REL);
   112	}
   113	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
