Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798700098;
	b=GdP9KaWCp8USmj2EmR+NxkK1Buw2qSXcUeqwb7JapTvOkWSdRfSJaAwESkOL5zYtrv5F
	 O64Oth7ISUxBtqqlZcQD/oOpBhoLNyT+hUFA+NxfYmVWo/e9/o5s2+LJji8MnhpNIkhsZ
	 7gdN6Un8wR6Kj7qCN1DhW4fyMgx6RLDhJ9GclYDIPgSQc040oyHjd+4gk9FEOpbSG+uPq
	 khd0I/wSVkl8WJsqtD/Fp2e8US0etkpNyseasRJq/jd5B04DLH3eOdCFY5OWnkWrSUwRN
	 huJs8pBG8uKJcXpt4sNxXMLHy8jsN73kXUCgX6O72JYgsvl+EBGncfOIoqPry1wkgFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798700098;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:Cc:
	 Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=ppd/gVSQy1DMw0XW7adihP6czcesMybjfX/+LcE7F6M=;
	b=3K5hnt2ezKiJDNTgqQrOef7oNtsVpAcops5Yh99Bxw4rCB2QnGdbdL7ZuAiEuTX1G5QP
	 T4dNABzKz0Hj15FqhrW+zd8q8ZRGnblcOzoStVG/HbUI8aQpuNH9SoiPqtU9mWw9bdMwi
	 At9QjQreKp1MByzOI3u+EM9bNvMLi6HzS/0dx1hIHbuHD0DUsnEppSga6BwVz+pVmMDyZ
	 yVtIPohbJeGKTF813q/HMvkeKp/yznDRjsjMK5GrmVY0PMyuR7d1tumk8rTnJ4Fc1+wuP
	 51ftw4QWZsgfbIvWlAVE4avpNIYB+JbCXW6jqYiAmmvmhWSCv1cYbLB+t+fWUXD0niA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L5b19vCP;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 893B3606A68F
	for <oe-kbuild-all@lists.linux.dev>; Thu, 31 Dec 2026 06:54:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 893B3606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L5b19vCP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798700098; x=1830236098;
  h=date:from:cc:subject:message-id:mime-version;
  bh=ppd/gVSQy1DMw0XW7adihP6czcesMybjfX/+LcE7F6M=;
  b=L5b19vCPRSkW6XTSw1O0Qu49h/oIgR6ByScY2NdIX96/fhuyQOT/5ESR
   Xd6poyoU2SJe0CwcDVuQ9rTIedsrehjU8eU7skBj9T7HM/V11yLij5Bdw
   gQWhZ7phq4QAcH3JSsa+XRbpmI/TvEu6aV11EpjsE5ph6Cc1gu/hzy4Mn
   d+2vpV9wTGspfJuxsCrqXeVGqFb8YzLNKFZk/EPBkXFDltnOlzzuZW9gC
   Vz87bTfOBihOyvVl6hwLEcBvCTL7bdb5YDEypKWeNnb230hUS/oa7vyi/
   5dhgncVXroL3cS/oJTSNlOyirFEPazrXxz44m/jJKS5Yj9LcvNVwpq2Xj
   Q==;
X-CSE-ConnectionGUID: 6+P0D0NCTWiLQFIXmv0WbA==
X-CSE-MsgGUID: l3HYb7ZRQW+8nOMy2nLtvA==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7580630"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7580630"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 22:54:56 -0800
X-CSE-ConnectionGUID: VSN3jwqZSJG+X0uymWDt9w==
X-CSE-MsgGUID: rKOzwn+cR5i5rUni1o+BeQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="22811037"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 30 Dec 2026 22:54:54 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjA3o-000000000K1-14YE;
	Thu, 31 Dec 2026 06:54:52 +0000
Date: Thu, 31 Dec 2026 07:54:27 +0100
From: kernel test robot <lkp@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 "Piotr =?utf-8?Q?Pi=C3=B3rkowski"?= <piotr.piorkowski@intel.com>
Subject: drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2202:1-20:
 pf_bulk_set_exec_quantum() asserts xe_gt_sriov_pf_master_mutex(gt) is held
 but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
 __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
Message-ID: <20261231074943.MAXsKnwx-lkp@intel.com>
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

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   f69035c81d74357401522b7e4275fa6d7f482a85
commit: 4f91e3a5b79f3962acff8038dfb89394496faa7d drm/xe/pf: Extract helpers for bulk EQ/PT provisioning
date:   9 months ago
config: x86_64-randconfig-2100-20261228 (https://download.01.org/0day-ci/archive/20261231/20261231074943.MAXsKnwx-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 4f91e3a5b79f ("drm/xe/pf: Extract helpers for bulk EQ/PT provisioning")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231074943.MAXsKnwx-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:254:1-20: pf_pick_vf_config() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:427:1-20: pf_push_vf_cfg() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:462:1-20: pf_get_spare_ggtt() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:474:1-20: pf_set_spare_ggtt() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:862:1-20: pf_get_spare_ctxs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:873:1-20: pf_set_spare_ctxs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:905:1-20: pf_release_config_ctxs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1210:1-20: pf_get_spare_dbs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1221:1-20: pf_set_spare_dbs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1252:1-20: pf_release_config_dbs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1481:1-20: pf_get_spare_lmem() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1492:1-20: pf_set_spare_lmem() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1623:1-20: pf_release_vf_config_lmem() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1766:1-20: xe_gt_sriov_pf_config_bulk_set_lmem_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1816:1-20: xe_gt_sriov_pf_config_get_lmem_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1835:1-20: xe_gt_sriov_pf_config_set_lmem_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2136:1-20: xe_gt_sriov_pf_config_set_exec_quantum_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2175:1-20: xe_gt_sriov_pf_config_get_exec_quantum_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
>> drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2202:1-20: pf_bulk_set_exec_quantum() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2369:1-20: xe_gt_sriov_pf_config_set_preempt_timeout_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2407:1-20: xe_gt_sriov_pf_config_get_preempt_timeout_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
>> drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2434:1-20: pf_bulk_set_preempt_timeout() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2634:1-20: xe_gt_sriov_pf_config_force_sched_priority_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2650:1-20: pf_reset_config_sched() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2744:1-20: pf_reset_config_thresholds() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))

vim +2202 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c

ac6598aed1b36d Michal Wajdeczko 2024-04-15  2195  
4f91e3a5b79f39 Michal Wajdeczko 2026-04-02  2196  static int pf_bulk_set_exec_quantum(struct xe_gt *gt, u32 exec_quantum,
4f91e3a5b79f39 Michal Wajdeczko 2026-04-02  2197  				    unsigned int first_vf, unsigned int num_vfs)
4610da71fc3e3f Michal Wajdeczko 2025-10-30  2198  {
4610da71fc3e3f Michal Wajdeczko 2025-10-30  2199  	unsigned int n;
4610da71fc3e3f Michal Wajdeczko 2025-10-30  2200  	int err = 0;
4610da71fc3e3f Michal Wajdeczko 2025-10-30  2201  
4610da71fc3e3f Michal Wajdeczko 2025-10-30 @2202  	lockdep_assert_held(xe_gt_sriov_pf_master_mutex(gt));
4610da71fc3e3f Michal Wajdeczko 2025-10-30  2203  
4f91e3a5b79f39 Michal Wajdeczko 2026-04-02  2204  	for (n = first_vf; n < first_vf + num_vfs; n++) {
4610da71fc3e3f Michal Wajdeczko 2025-10-30  2205  		err = pf_provision_exec_quantum(gt, VFID(n), exec_quantum);
4610da71fc3e3f Michal Wajdeczko 2025-10-30  2206  		if (err)
4610da71fc3e3f Michal Wajdeczko 2025-10-30  2207  			break;
4610da71fc3e3f Michal Wajdeczko 2025-10-30  2208  	}
4610da71fc3e3f Michal Wajdeczko 2025-10-30  2209  
4f91e3a5b79f39 Michal Wajdeczko 2026-04-02  2210  	return pf_config_bulk_set_u32_done(gt, first_vf, num_vfs, exec_quantum,
4610da71fc3e3f Michal Wajdeczko 2025-10-30  2211  					   pf_get_exec_quantum, "execution quantum",
4610da71fc3e3f Michal Wajdeczko 2025-10-30  2212  					   exec_quantum_unit, n, err);
4610da71fc3e3f Michal Wajdeczko 2025-10-30  2213  }
4610da71fc3e3f Michal Wajdeczko 2025-10-30  2214  

:::::: The code at line 2202 was first introduced by commit
:::::: 4610da71fc3e3f3726dc19c9acaa054b003113d6 drm/xe/pf: Add functions to bulk configure EQ/PT on GT

:::::: TO: Michal Wajdeczko <michal.wajdeczko@intel.com>
:::::: CC: Michal Wajdeczko <michal.wajdeczko@intel.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
