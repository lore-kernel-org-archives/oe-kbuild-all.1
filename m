Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255607;
	b=wNNw1+y1LE7Mprp0L87hZwLI9B4kiEdkI0anaWAEfrs1POJ3v39skllQnI3Z8AB09UVr
	 JPygdOkvuB/9mo4AfMGydYDDtzPwiHTQDEQxufkef5A4DSp6vHQQBXBPIXknV5jxWXS61
	 Rcy4osHtwNir+fIwFPCQhet/qLFNzaaJl2eiqrjv9LTENtnPEVZ+04FhqwU3Yw105rFV/
	 D/Gol9lSQMiAMOozwVKzK/j2ehKjiYm5baeWaB3Rvu8Uq2tfeAnBgZKBfTYQeX+uWAwRd
	 aoUki1oWiqMl3P/Ia6JrPo8FCzMZWswCE9LCE6FW9nbE05M2rBwtZJJbV5o8TeO2WNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255607;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=0xI7Bw4m7RjqQq62MA3nrqzRAwcxZNzL8zJo/0AgSpc=;
	b=kCB5YmvbziMfrDPK3uGuCePE0OGb6a1E5fizvP4rnqUy7yJZFePl5V6XrgEAOa3M733w
	 vUrxmEWQXRVh3vtg3msOPD1n052BAH9UaDk0wLEdtLjYc3+X8jdSzPjpi8S/UIxKATE82
	 v5nQzij5wWS6Ne9C2JREgevt/hv4LbW+lo88anzqKSmM0z92vrgrjXkRLc5uoadAMNP/v
	 A/1PVIugFOU7iRGyjYRzG5jxDsW1VmR+bZK6CzWw0C+3Sq4U2VMGWnqBHpJaygzmrmrb5
	 qB3DvGb9G5Q58q+C8oUmBtPlLeJYApY2cE33cWXnL9XzmuiuHx6giVGzWbyokhqEWFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lA0wnL1u;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68CA1606A31D
	for <oe-kbuild-all@lists.linux.dev>; Mon, 14 Dec 2026 13:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68CA1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lA0wnL1u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797255607; x=1828791607;
  h=date:from:to:cc:subject:message-id;
  bh=0xI7Bw4m7RjqQq62MA3nrqzRAwcxZNzL8zJo/0AgSpc=;
  b=lA0wnL1uoORhQsxZiF6U+L8a+ine5ot9+VEqI1R/QZ2/W/ie4NuJVZ05
   SuR8aquP5FfksPzMxW+OeoR23V0RWseLn6cC+VxDCCqefBMcLiEuixI0j
   uWENR/Nd8IrHmXIwMGPx4ZOvEFc4CpTtQuYmR/amI4quBWk6ZZLDi6H5m
   J4Xq2+mdqBBPzG9WqpJUmTPOGN+TDOkxjFNsT/WrizXqFXHbI+azpTjV6
   tnw4XGH1Vbmwv3Pn3bE0ZvbFeOucqJU1TwZMXjaVmWoWjiAuvqyw9tCfx
   myqwWL63e6z9WmhjVeBTh9I+ZkYoGjgkhMojYQQbG0D75MA1kfEyFnp/p
   Q==;
X-CSE-ConnectionGUID: ChwGAK7FRjGAZqVjPJHJWQ==
X-CSE-MsgGUID: WiNq9bzSQfuN3wjM0Y25Hw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6298325"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6298325"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 05:40:07 -0800
X-CSE-ConnectionGUID: IDkRNSD7SmSO4+ESlArhtQ==
X-CSE-MsgGUID: mfYZqUMrQk+LQZruzqsgPQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="18294783"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 14 Dec 2026 05:40:06 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xd6Hb-000000002t7-1Q8o;
	Mon, 14 Dec 2026 13:40:03 +0000
Date: Mon, 14 Dec 2026 14:39:03 +0100
From: kernel test robot <lkp@intel.com>
To: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [srivatsabhat:prototype/cascaded-cpu-bring-up 15/30]
 Warning: kernel/cpu.c:125 struct member 'wd_guard' not described in
 'cpuhp_cpu_state'
Message-ID: <20261214143029.0tmp4Lxt-lkp@intel.com>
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
commit: 92a13b800b5cf53f797430e625019100320f8ed8 [15/30] cpu/hotplug: run watchdog setup locally and service ready boot work
config: arc-randconfig-2200-20261214 (https://download.01.org/0day-ci/archive/20261214/20261214143029.0tmp4Lxt-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 16.2.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261214/20261214143029.0tmp4Lxt-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261214143029.0tmp4Lxt-lkp@intel.com/

All warnings (new ones prefixed by >>):

   Warning: kernel/cpu.c:125 struct member 'cohort' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:125 struct member 'activation' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:125 struct member 'prefix_running' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:125 struct member 'row_timing' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:125 struct member 'boot_group' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:125 struct member 'prefix_limit' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:125 struct member 'boot_assets' not described in 'cpuhp_cpu_state'
>> Warning: kernel/cpu.c:125 struct member 'wd_guard' not described in 'cpuhp_cpu_state'
>> Warning: kernel/cpu.c:125 struct member 'row_notify' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:125 struct member 'boot_parent_plus_one' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:125 struct member 'prefix_sample' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:125 struct member 'local' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:363 struct member 'bulk' not described in 'cpuhp_step'
   Warning: kernel/cpu.c:363 struct member 'commit_prefix' not described in 'cpuhp_step'
   Warning: kernel/cpu.c:4660 function parameter 'policy' not described in 'cpuhp_install_state_cpuslocked'
   Warning: kernel/cpu.c:4660 function parameter 'commit_prefix' not described in 'cpuhp_install_state_cpuslocked'
   Warning: kernel/cpu.c:4660 expecting prototype for __cpuhp_setup_state_cpuslocked(). Prototype was for cpuhp_install_state_cpuslocked() instead
   Warning: kernel/cpu.c:125 struct member 'cohort' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:125 struct member 'activation' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:125 struct member 'prefix_running' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:125 struct member 'row_timing' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:125 struct member 'boot_group' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:125 struct member 'prefix_limit' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:125 struct member 'boot_assets' not described in 'cpuhp_cpu_state'
>> Warning: kernel/cpu.c:125 struct member 'wd_guard' not described in 'cpuhp_cpu_state'
>> Warning: kernel/cpu.c:125 struct member 'row_notify' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:125 struct member 'boot_parent_plus_one' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:125 struct member 'prefix_sample' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:125 struct member 'local' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:363 struct member 'bulk' not described in 'cpuhp_step'
   Warning: kernel/cpu.c:363 struct member 'commit_prefix' not described in 'cpuhp_step'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
