Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798596044;
	b=5gnnAIHj6SSME2cba82aCkmltpMhulCWdOAo2+zw0ljqZkbGe9wlSBffXPwd3VmkgzlO
	 pEnVFSPdtT7EXT+O6xOZy57d8hOKgTRRrsYauBtIDnjo8hDhexHDith2Iry3AZeGWQ6f8
	 pJeCwpxIQ0B2Jmz1bBVmirxPwnA7JD/syCdGyV3zlTZTWXhAOH+MRRiTuZN4WMs4A6zow
	 UT0TEH60zv16AUhlVCFubBul++g4ipw92nfhaqqfffB4FN/qJ+VJoRwKTz4KOPhVn6pQj
	 ZH15ZZXtNf/woUbNe7+k8LaQSUw3FiHe4EGNivph1MVz+NXFwfVj2E/fAyT9tbbLQFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798596044;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=mXlYDVVdmaWDuzLA41AKoe7dETLtCiLj/1HdRGjOtQo=;
	b=419PVMkENsyAcxyf0bCuaugV4iJNF4AIC4ixe5guafzrH7CPTzeFnw3rhtb1MWYBh1ZI
	 JDzrrkUwXxN12f6eLnJtZk9ciywq6RQxEGirkRbMpaBntWtxDGPWBm4rIz6gnMtzokOwc
	 5CWetUBgTFR6KcA50+bst4RTD/AC61NI405pBNXE6SsDg0/bHU5sSDzWEM9GawGbd3ChZ
	 ZXIXaZaFLvgs+/ziAqCP8Jcvr2wtUjV94Q0q7Y//A3mepkv93WUynXvuWl8Qj6dZqMSef
	 UV+thKKvZQ3anw8Rs3XbKJfvEzEwwdAypOJQs5kQLF9jeJZzd1pseQ2uNWYTNto3kXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KaVfJLYp;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC046606A31F
	for <oe-kbuild-all@lists.linux.dev>; Wed, 30 Dec 2026 02:00:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC046606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KaVfJLYp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798596043; x=1830132043;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=mXlYDVVdmaWDuzLA41AKoe7dETLtCiLj/1HdRGjOtQo=;
  b=KaVfJLYp6LV2L45uIP7pYsTBS+ezsZremBvEkuSgvhyvTLn0luyi13tK
   fqBbSSPYYLVBhkU8iMPBi4K9owgxpgdmOdycgoi4qinfAXzCfb/1jOkc2
   syf5x5MdsI8dw5NqbdcCGXvWd21FzDZICKU1RSwCtbJ5RHUIukenyrdw4
   LsCYjwOW0+ztmfZbTgQi+zCcJrawrtuexC3PjCTsRQO0kqwUQBx9fYfNo
   xYjUDPFg8Ax2kTxVfBmnXkKRa98DunlOaKpeYDl6yZqbyGzUELQet7kqV
   g5lyH4oRrH/IjmeSvfHrPa2FpciPvXTAOwaectMgOvIHmpze3cBKd67d5
   g==;
X-CSE-ConnectionGUID: rae3imSwT4mrUtwRqIL8AA==
X-CSE-MsgGUID: bAbW9uJvQLulnjqUxghVbg==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7471075"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7471075"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 18:00:42 -0800
X-CSE-ConnectionGUID: 1EgA0rZwQ9SiaAwedA1W4Q==
X-CSE-MsgGUID: ZwHH/90XS2SlMXboev/tzA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="20624518"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 29 Dec 2026 18:00:41 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiizW-000000004TB-2qGg;
	Wed, 30 Dec 2026 02:00:38 +0000
Date: Wed, 30 Dec 2026 03:00:15 +0100
From: kernel test robot <lkp@intel.com>
To: "Piotr =?utf-8?Q?Pi=C3=B3rkowski"?= <piotr.piorkowski@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
Subject: drivers/gpu/drm/xe/xe_sriov_pf_provision.c:43:1-20:
 pf_provision_vfs() asserts xe_sriov_pf_master_mutex(xe) is held but lacks
 __must_hold(xe_sriov_pf_master_mutex(xe)) or
 __must_hold_shared(xe_sriov_pf_master_mutex(xe))
Message-ID: <20261230025807.E4F3IehQ-lkp@intel.com>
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
commit: 5fde66fb43d806709909d97382bc952d0136b544 drm/xe/pf: Provision VFs under mutex
date:   7 weeks ago
config: x86_64-randconfig-2100-20261228 (https://download.01.org/0day-ci/archive/20261230/20261230025807.E4F3IehQ-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 5fde66fb43d8 ("drm/xe/pf: Provision VFs under mutex")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261230025807.E4F3IehQ-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/xe/xe_sriov_pf_provision.c:43:1-20: pf_provision_vfs() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))
   drivers/gpu/drm/xe/xe_sriov_pf_provision.c:61:1-20: pf_unprovision_vfs() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))
   drivers/gpu/drm/xe/xe_sriov_pf_provision.c:123:1-20: pf_reprovision_default() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))
   drivers/gpu/drm/xe/xe_sriov_pf_provision.c:397:1-20: pf_bulk_apply_priority() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))

vim +43 drivers/gpu/drm/xe/xe_sriov_pf_provision.c

    35	
    36	static int pf_provision_vfs(struct xe_device *xe, unsigned int num_vfs)
    37	{
    38		struct xe_gt *gt;
    39		unsigned int id;
    40		int result = 0;
    41		int err;
    42	
  > 43		lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
    44	
    45		for_each_gt(gt, xe, id) {
    46			err = xe_gt_sriov_pf_config_set_fair_sched_locked(gt, num_vfs);
    47			result = result ?: err;
    48			err = xe_gt_sriov_pf_config_set_fair_locked(gt, VFID(1), num_vfs);
    49			result = result ?: err;
    50		}
    51	
    52		return result;
    53	}
    54	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
