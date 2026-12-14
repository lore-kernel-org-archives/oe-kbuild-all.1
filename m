Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260538;
	b=FigifPY3YeOqMEJJzG/2y4bVrhv0vJZRgLctlpjGhg08YqJr1gHTJp1s+EptPD3aFhO4
	 vPaurtTM6E10ci8rsPA9AFs2cD+q8Za+xwrqzVJcVCQmkralRYnlKnl0i/TV0mC18FLZT
	 BgJLIQHE5IKdfpOaNHTDqgusKoaXAud1LDZLzLi8DC6ic7vmfhkVfLHFbm6UA6G4gsc2+
	 ol79YHSbxCTnjP5CcDZ5y2TEa2pV4hPzkVqORPYtZez4UEAdXaQFcLkxFBkMLqS3TBGHy
	 z8yjE7BqLC0qqC7OJSaNU1EgBHhbSZrtV7hBwn3QXjjl9RcwRChy6FUSbm/p+v9fH2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260538;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=yOEeO6YBh32ddXHrOyD4MQNGFyIf4tL2sFIzEcuLNL4=;
	b=lG3LxIOzGnlpnbL71wXO1cGl6DB6LQqDx0umFUF7D3y9emFBR16+q9T4FA0h/6xgb6Zg
	 rlESvcUH9vO4Q26lvULrwmXXfMve9aleEhHl+uhOCcxni1HCNXDnGah6YSuTeV8sP+oUl
	 kBcqd4B/wa8QaVx5aO8KY1LLi4TfBIQWjomdvydhAsdWy5E/rphD2Gb0Vr3VXwcmkeQNO
	 a+Id965Fk/oDw0UoL4i+gwq7mNU8Xr3TXjjgfv6LR0SiWABrpuTj47xlEHdBHYFcclUES
	 R8pZjQ6aQAZlHk/LLOO3ZZ0GPugVIrJVyKP4H8jk8rtwYZD9jVjoroFNHA9k2oUmz2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Mgg9j0cX;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B93CE60A3833
	for <oe-kbuild-all@lists.linux.dev>; Mon, 14 Dec 2026 15:02:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B93CE60A3833
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Mgg9j0cX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797260538; x=1828796538;
  h=date:from:to:cc:subject:message-id;
  bh=yOEeO6YBh32ddXHrOyD4MQNGFyIf4tL2sFIzEcuLNL4=;
  b=Mgg9j0cXLgVZ4GLVa9NKkARuu+6pKZyHKlTlqzO1EWMDW8KVCEuMGsNN
   K6I48k+7Y7PSVY7gGCWVVGXZ7ZSsp6S2R7LdU5LKdpHZMgguopp4FxFG4
   GrSAEdUAdVcqyX2hq4tKiFdTBBB7YHvJwncekZl+Rdnbd9lOg0S4gt3/K
   zF+sBWK3vFtAnbfhY3w1rqedl6JmhKUztTZJJi2MVjbf+2v5LKKsZSh07
   zCkCjp9gaFgaewweOOoXIu2/OV7OfdOVgpZFCQ2VqdzCV/stHd8EfMO7W
   L6nxuW6CJuIGfBsqcdnSFrXTzVwbXdSeAgiXsT5xsR6M9Ny5XtYRhlqFg
   g==;
X-CSE-ConnectionGUID: fVeZacIzTM630Z3fUYLzIQ==
X-CSE-MsgGUID: 4Gnwn6K4R36LNs+ryAiw7A==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6222885"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6222885"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 07:02:17 -0800
X-CSE-ConnectionGUID: UZhpCvSuRROVbIRBaf3h4Q==
X-CSE-MsgGUID: lOLN29THT3WCKYid3Ph2wA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16476511"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 14 Dec 2026 07:02:13 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xd7Yz-000000002uX-0Nfq;
	Mon, 14 Dec 2026 15:02:05 +0000
Date: Mon, 14 Dec 2026 16:01:41 +0100
From: kernel test robot <lkp@intel.com>
To: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [srivatsabhat:prototype/cascaded-cpu-bring-up 19/30]
 Warning: kernel/cpu.c:140 struct member 'ctrlprep' not described in
 'cpuhp_cpu_state'
Message-ID: <20261214160011.buunD8hF-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/srivatsabhat/linux.git prototype/cascaded-cpu-bring-up
head:   ddf7af18ae4cda41c156df50f07dc6de202823cf
commit: 8548b459381eae44c98830d0c528f81c1fc902c4 [19/30] cpu/hotplug: delegate audited PREPARE walks to staging owners
config: arc-randconfig-2200-20261214 (https://download.01.org/0day-ci/archive/20261214/20261214160011.buunD8hF-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 16.2.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261214/20261214160011.buunD8hF-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261214160011.buunD8hF-lkp@intel.com/

All warnings (new ones prefixed by >>):

   Warning: kernel/cpu.c:140 struct member 'cohort' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:140 struct member 'activation' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:140 struct member 'prefix_running' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:140 struct member 'row_timing' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:140 struct member 'onekick' not described in 'cpuhp_cpu_state'
>> Warning: kernel/cpu.c:140 struct member 'ctrlprep' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:140 struct member 'boot_group' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:140 struct member 'prefix_limit' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:140 struct member 'boot_assets' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:140 struct member 'wd_guard' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:140 struct member 'row_notify' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:140 struct member 'boot_parent_plus_one' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:140 struct member 'prefix_sample' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:140 struct member 'one_sample' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:140 struct member 'local' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:378 struct member 'bulk' not described in 'cpuhp_step'
   Warning: kernel/cpu.c:378 struct member 'commit_prefix' not described in 'cpuhp_step'
   Warning: kernel/cpu.c:5560 function parameter 'policy' not described in 'cpuhp_install_state_cpuslocked'
   Warning: kernel/cpu.c:5560 function parameter 'commit_prefix' not described in 'cpuhp_install_state_cpuslocked'
   Warning: kernel/cpu.c:5560 expecting prototype for __cpuhp_setup_state_cpuslocked(). Prototype was for cpuhp_install_state_cpuslocked() instead
   Warning: kernel/cpu.c:140 struct member 'cohort' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:140 struct member 'activation' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:140 struct member 'prefix_running' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:140 struct member 'row_timing' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:140 struct member 'onekick' not described in 'cpuhp_cpu_state'
>> Warning: kernel/cpu.c:140 struct member 'ctrlprep' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:140 struct member 'boot_group' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:140 struct member 'prefix_limit' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:140 struct member 'boot_assets' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:140 struct member 'wd_guard' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:140 struct member 'row_notify' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:140 struct member 'boot_parent_plus_one' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:140 struct member 'prefix_sample' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:140 struct member 'one_sample' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:140 struct member 'local' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:378 struct member 'bulk' not described in 'cpuhp_step'
   Warning: kernel/cpu.c:378 struct member 'commit_prefix' not described in 'cpuhp_step'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
