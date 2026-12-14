Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252487;
	b=y2GKKbUHZoF1/zktHfV2jf874RuUUO6RbQAhkz28snX548BldPIFp04Nxtwy213QPbM7
	 zK4/ANJCuX2wu7jriXjHgBzeU+IInHPrFmcr7MtSjzT0IWMbg7ZoIlsdJH6QuGUz5+N/E
	 qE+kfxtoxrQA8eGgPBm6umPb6MX2/TsvQQ1uLgbPqToj+8x99wKekNIqZyl2eWsmq8evu
	 TaXIanQJ0gUrOQ4PCYIB/Hc525GZOb77eJ6rvNGLXuLgUO44TduOP30JTwMTajptRYJ6n
	 DE4IDdnktgCGh55YuNH/DUor8MA/sVkf+oKlDQ9QEFrKfST85QOnkqiq3thsV7dwQ+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252487;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=6wcybCsJ550jNfYKhyPFCF2KiKnWupMCSVNZzPD9GGA=;
	b=GkjgLByqhFrhSTDgChxA2hEtovGjTiwfcka1A8dUpVioUY3s3aqI3zfF9xYbMS+eyJHr
	 MwU+NOemm7lU164mVKHvSTjTZw+J/riOJBGfO2QPSYiVcAkeq/ViLnJ11zT1adBfFHKUY
	 cBFpsmyCF3XCwsxgqXhv6TqsWcZ1188kOayvIb4wvoI+KcqfCk7ld8AFvkTuYlc373+xx
	 tqzR9dNwWuPurjVjHDvTK/TQc5I2E0tdd0ouPPzsbjuEetmokct+7NBOnlf6UiVzKimNG
	 +R9OQhp4XElR58FDDhQY6IoM4Nm8NPvKK8/9IGHPRBMSb4jCmsHh+QkvvbivqOP6kFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f4z2NYt0;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2F17606A329
	for <oe-kbuild-all@lists.linux.dev>; Mon, 14 Dec 2026 12:48:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2F17606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f4z2NYt0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797252487; x=1828788487;
  h=date:from:to:cc:subject:message-id;
  bh=6wcybCsJ550jNfYKhyPFCF2KiKnWupMCSVNZzPD9GGA=;
  b=f4z2NYt0XIq9zw/gdPfa+L2yKnZM0/HfXiXJjTMPpuhSiqHKQuYF/fgZ
   +2FD2aXnRVMal9JclD8MRZ4O0Zg5bCO0NSg+hjCgXBEWtRoFm8O1qBqxk
   RVzTXVhE3+fI7UgizJdxXmkHypr20hsEkfoeDIqFytLT57bpdIJctsuB+
   l4v7NFRYfguFq6CxIzlmDa52cAVqqD9aL4PhNi7011IH1VV/syrSxNWuD
   UOcf0+lTC3cp+tmJuXJoc0/vDn+ZipwhGPHQjBBTfqHQ11QlmCt33bUgC
   uXtR8VdFVvQU6qd17agytQd0kgvMhRP0EGDqV3nneO0c4Rmmfda0tBbbH
   w==;
X-CSE-ConnectionGUID: i3nxFc8JTwyX7oyCRLPCDA==
X-CSE-MsgGUID: WtCE2eZZSRqsEcTuZZNt9w==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6390862"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6390862"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 04:48:06 -0800
X-CSE-ConnectionGUID: AoyV4ySKTB6FsHxHCrJiGw==
X-CSE-MsgGUID: EVObjosNSiu8OwoH4eonHw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16832757"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 14 Dec 2026 04:48:06 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xd5TG-000000002sd-3ndw;
	Mon, 14 Dec 2026 12:48:02 +0000
Date: Mon, 14 Dec 2026 13:47:40 +0100
From: kernel test robot <lkp@intel.com>
To: "Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [srivatsabhat:prototype/cascaded-cpu-bring-up 13/30]
 Warning: kernel/cpu.c:123 struct member 'cohort' not described in
 'cpuhp_cpu_state'
Message-ID: <20261214134407.Rjdg3XvW-lkp@intel.com>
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
commit: 58888e776953021e9bc3028a3f6054ca389629fc [13/30] cpu/hotplug: combine native boot groups with per-core SMT admission
config: arc-randconfig-2200-20261214 (https://download.01.org/0day-ci/archive/20261214/20261214134407.Rjdg3XvW-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 16.2.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261214/20261214134407.Rjdg3XvW-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261214134407.Rjdg3XvW-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: kernel/cpu.c:123 struct member 'cohort' not described in 'cpuhp_cpu_state'
>> Warning: kernel/cpu.c:123 struct member 'activation' not described in 'cpuhp_cpu_state'
>> Warning: kernel/cpu.c:123 struct member 'prefix_running' not described in 'cpuhp_cpu_state'
>> Warning: kernel/cpu.c:123 struct member 'row_timing' not described in 'cpuhp_cpu_state'
>> Warning: kernel/cpu.c:123 struct member 'boot_group' not described in 'cpuhp_cpu_state'
>> Warning: kernel/cpu.c:123 struct member 'prefix_limit' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:123 struct member 'boot_assets' not described in 'cpuhp_cpu_state'
>> Warning: kernel/cpu.c:123 struct member 'boot_parent_plus_one' not described in 'cpuhp_cpu_state'
>> Warning: kernel/cpu.c:123 struct member 'prefix_sample' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:123 struct member 'local' not described in 'cpuhp_cpu_state'
>> Warning: kernel/cpu.c:361 struct member 'bulk' not described in 'cpuhp_step'
>> Warning: kernel/cpu.c:361 struct member 'commit_prefix' not described in 'cpuhp_step'
>> Warning: kernel/cpu.c:4040 function parameter 'policy' not described in 'cpuhp_install_state_cpuslocked'
>> Warning: kernel/cpu.c:4040 function parameter 'commit_prefix' not described in 'cpuhp_install_state_cpuslocked'
>> Warning: kernel/cpu.c:4040 expecting prototype for __cpuhp_setup_state_cpuslocked(). Prototype was for cpuhp_install_state_cpuslocked() instead
>> Warning: kernel/cpu.c:123 struct member 'cohort' not described in 'cpuhp_cpu_state'
>> Warning: kernel/cpu.c:123 struct member 'activation' not described in 'cpuhp_cpu_state'
>> Warning: kernel/cpu.c:123 struct member 'prefix_running' not described in 'cpuhp_cpu_state'
>> Warning: kernel/cpu.c:123 struct member 'row_timing' not described in 'cpuhp_cpu_state'
>> Warning: kernel/cpu.c:123 struct member 'boot_group' not described in 'cpuhp_cpu_state'
>> Warning: kernel/cpu.c:123 struct member 'prefix_limit' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:123 struct member 'boot_assets' not described in 'cpuhp_cpu_state'
>> Warning: kernel/cpu.c:123 struct member 'boot_parent_plus_one' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:123 struct member 'prefix_sample' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:123 struct member 'local' not described in 'cpuhp_cpu_state'
   Warning: kernel/cpu.c:361 struct member 'bulk' not described in 'cpuhp_step'
   Warning: kernel/cpu.c:361 struct member 'commit_prefix' not described in 'cpuhp_step'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
