Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258069;
	b=nplyzcN2eukuLcval5WrmXDdi7KfhblrNjN5G+8PfenDxjyUlTdG6JoTN+Wk+hgfE/Iy
	 4qCxmCA3Uspy0GCATNNhUfRJAzhF8FVfp7CwPazuIqAMQsRVtQ/kRvm4Iflzkco+Tx4fK
	 cbH3bTXd8PLrYGk/9Hz3y6ctCjGJ/vS0+J0M1N4ImtZm0zYDQ8+Tad4L4YXY6A/oBDXww
	 0ZQ4GkiKtaS/P9/UkT4yaDW8xwERjZ76KhwGEp5tnBK9yRK5n2yu2v4rUthSzs9rEXJrC
	 hAmyeFCM3mB82MVZSGNHjoJ53YKyQT8vM0reiVRptNrdbSmdDK7NrxAx7Me2yBkCPYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258069;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=6+P4vV+xE9FYQqcGZWqs0QGPiYkB8ZQ4r5LplVPLCko=;
	b=UMfhW1G2bWnW0PjS8XfmKMCipYTLQlgi5qOy5BZymHCi+4JQGGkz3Tif7ny0bgZ95nTi
	 /NEZNP+AWoWtI2cjE3ftYc/OWdSFDCzUEWKpbuSoDKF1xgDtGhpNJaVxZIjy4FOg+6TQW
	 4++hCy2eZg2Yaef9DgYz7qCYaiCzgkcwxD9Nvs2BYbEH0cqcqWbNik3qA4rQ+ANRfpnuU
	 Wb7WCihncoqtx7RRz+pxTlTZfUheuqd0Ka/2nv+xfSgNfQYS2MTaj2QxVEmYDdNnzBXxY
	 mQ9b/C39GtRuGsoKgbFOiFexAq+4BKh+i5HOgyHqKCqjPxcZVH3oX2cHHl0SM8eplHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dOf3c+xq;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1350D606A31D
	for <oe-kbuild-all@lists.linux.dev>; Mon, 14 Dec 2026 14:21:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1350D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dOf3c+xq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797258069; x=1828794069;
  h=date:from:to:cc:subject:message-id;
  bh=1mPOaru1JaPibBvIImk4PzI/rykCJeEi5V6cnSItST4=;
  b=dOf3c+xqIHKjBJyhCk18otYGQp1XIlLJ+gMriCU5x4bhJLZcJsCRFrNU
   LfZ5Hjy6EijRcKvmB2bBS272W+ZlWLZwEBBtkFqpu0LG0+Ffhyq5BeMrp
   6SZSSRVymF1xkDf6mMZV9rsmmfUJ9aLb4XDw1s+3nlGgltXgRYgvoXI5Y
   eB6qjCKuNns3Gqab0IWDt93Ey+RzPl/+nogek4Kp+PtpRtqZEyWHDO/TG
   K50A4YmsKNbmhmZAtEz4JnS4OEkE8okhYF8dYsqt58GQj75Rn8conzmGb
   7wz7RIOd+mSOFYdOKIlrvpI0eHCyL8SzmiunzNipDftlIIHeaSuXP03vC
   g==;
X-CSE-ConnectionGUID: MCqBZvdiTluiAWDKBCvu0w==
X-CSE-MsgGUID: gw9N0LPMTRypUbFlU3Uvbg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="1039812"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="1039812"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 06:21:08 -0800
X-CSE-ConnectionGUID: coMC1tB5RxeX8K/++ohWjw==
X-CSE-MsgGUID: cE4Sb9PhQ+6DPRvyrX0v4A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16680045"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 14 Dec 2026 06:21:07 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xd6vI-000000002uD-2od0;
	Mon, 14 Dec 2026 14:21:04 +0000
Date: Mon, 14 Dec 2026 15:20:42 +0100
From: kernel test robot <lkp@intel.com>
To: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [srivatsabhat:prototype/cascaded-cpu-bring-up 16/30]
 Warning: kernel/cpu.c:139 struct member 'onekick' not described in
 'cpuhp_cpu_state'
Message-ID: <20261214151404.VbTExOoZ-lkp@intel.com>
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
commit: edc8bc0d43c4fe93e92b1a8cfec3ee6775dc5fcb [16/30] cpu/hotplug: let boot APs finish startup after one native kick
config: arc-randconfig-2200-20261214 (https://download.01.org/0day-ci/archive/20261214/20261214151404.VbTExOoZ-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 16.2.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261214/20261214151404.VbTExOoZ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261214151404.VbTExOoZ-lkp@intel.com/

All warnings (new ones prefixed by >>):

   Warning: kernel/cpu.c:139 struct member 'cohort' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:139 struct member 'activation' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:139 struct member 'prefix_running' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:139 struct member 'row_timing' not described in 'cpuhp_cpu_state'
>> Warning: kernel/cpu.c:139 struct member 'onekick' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:139 struct member 'boot_group' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:139 struct member 'prefix_limit' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:139 struct member 'boot_assets' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:139 struct member 'wd_guard' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:139 struct member 'row_notify' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:139 struct member 'boot_parent_plus_one' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:139 struct member 'prefix_sample' not described in 'cpuhp_cpu_state'
>> Warning: kernel/cpu.c:139 struct member 'one_sample' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:139 struct member 'local' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:377 struct member 'bulk' not described in 'cpuhp_step'
   Warning: kernel/cpu.c:377 struct member 'commit_prefix' not described in 'cpuhp_step'
   Warning: kernel/cpu.c:5152 function parameter 'policy' not described in 'cpuhp_install_state_cpuslocked'
   Warning: kernel/cpu.c:5152 function parameter 'commit_prefix' not described in 'cpuhp_install_state_cpuslocked'
   Warning: kernel/cpu.c:5152 expecting prototype for __cpuhp_setup_state_cpuslocked(). Prototype was for cpuhp_install_state_cpuslocked() instead
   Warning: kernel/cpu.c:139 struct member 'cohort' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:139 struct member 'activation' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:139 struct member 'prefix_running' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:139 struct member 'row_timing' not described in 'cpuhp_cpu_state'
>> Warning: kernel/cpu.c:139 struct member 'onekick' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:139 struct member 'boot_group' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:139 struct member 'prefix_limit' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:139 struct member 'boot_assets' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:139 struct member 'wd_guard' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:139 struct member 'row_notify' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:139 struct member 'boot_parent_plus_one' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:139 struct member 'prefix_sample' not described in 'cpuhp_cpu_state'
>> Warning: kernel/cpu.c:139 struct member 'one_sample' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:139 struct member 'local' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:377 struct member 'bulk' not described in 'cpuhp_step'
   Warning: kernel/cpu.c:377 struct member 'commit_prefix' not described in 'cpuhp_step'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
