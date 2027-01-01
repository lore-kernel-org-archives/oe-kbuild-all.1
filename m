Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798764093;
	b=x7Pv6joP+zf2hJZq1Zwvug/PbMsLyZle/w9HgKSyFxn+aBCGp0HZn8OTxi1xYKzn37sR
	 0962YofXzqgRUG2UhUKGqRvv/rSGPjONAItUjNRbSnRvneNAPHwyudH52io8Qz6jxmWMn
	 iegbgZgNMZMWCmHESzc8Wit6t5j1mt1ClZe5XdXREuyD7uBs77mMtPeXaVs+3OQUMRfGz
	 gkMk3MNk8ALGPnkwSZzTEXTGQVjvUFU8SY6mTqWR5sjX+2fIC8mOM6rLRYT3m9fVDVunI
	 5zpzA9o36znTT17b7Yb+AndazqhJ/kbb4eYCmnWSdAo/kfLOn/4uGGvRhysRQUHT7Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798764093;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=JxtOXtjuNuFf0dZSj7tvB9SufBN2NBrKWpWPDMMD/DU=;
	b=0HicSuTOC0SgXw/CW54+L7rohiUu8wHJUFyfDU92C4KcdFX2tBIBXTozsZsKe1QoX2jR
	 lqUlIpdQvjRj+2tWcdWX/+/Da9L6l+TyRctUJkobHwL1pzglF+TmvpIpvZnufAVMDO7XH
	 cyi1xVrUYF2NCj8TpZKpNf6ayk0rogo1hmfp598xZps3O7Cu5UtMRMiFKUZELVjQjllS5
	 ByV1dgUlFBnaquL0fHfcB34Y/ryLp2blWfE6k3olpuKSLZpxOv+fRiC9ezrX6BbN0ntl8
	 P2RJvDxKGBU0Ne1QqECVxQSLq6BwHg9rlTGw3veiJedXczM1hC5uAPoF5U0QaS2j2Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fnsIIKiu;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 464E9606A683
	for <oe-kbuild-all@lists.linux.dev>; Fri,  1 Jan 2027 00:41:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 464E9606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fnsIIKiu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798764092; x=1830300092;
  h=date:from:to:cc:subject:message-id;
  bh=JxtOXtjuNuFf0dZSj7tvB9SufBN2NBrKWpWPDMMD/DU=;
  b=fnsIIKiuNtJ0854a0VN5VeyJ1UDa57uZBvMvOE9IKgo5Fg6w7bSJ4XHr
   B814zN2oUzAIqW+PkvhRGJjZkpCawFnovmp4+9nz41K7ZMtPY02ZSKhuA
   UMFOlN4lotBDFTRX9jhrS4Qr2wH8joSGSQRqXArR38E8VsRjju5MloKLS
   5oKL6tf3hpAqnGFspxh+Wu7b78fmAEVs0bdP08PJpAkNrH9A/eizGCOga
   iZKRhs08P2BA7D/z3rfHS4XJanTvBKOG1ivM82e75MTzy1KRZBo60UcJg
   jxw4/q891gMdUqFyDiHJbwY9xYeLrS9GHffubRV5zkJhVWuaDlZA3FvDV
   w==;
X-CSE-ConnectionGUID: B6ptJ9QxS5a5g2zH9Bgk4Q==
X-CSE-MsgGUID: L0kQDcx6TUu0yEx/Nsq1gA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7700058"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7700058"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 16:41:32 -0800
X-CSE-ConnectionGUID: u0Jea8azQradfj+aurT/ng==
X-CSE-MsgGUID: uO4Y6vvTQSSCbCiWeM5pCQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="18170943"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 31 Dec 2026 16:41:31 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjQi0-000000000jT-0Ckd;
	Fri, 01 Jan 2027 00:41:28 +0000
Date: Fri, 01 Jan 2027 01:40:28 +0100
From: kernel test robot <lkp@intel.com>
To: Bommu Krishnaiah <krishnaiah.bommu@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Matthew Brost <matthew.brost@intel.com>
Subject: drivers/gpu/drm/xe/xe_migrate.c:292:1-20:
 xe_migrate_fence_set() asserts &m->job_mutex is held but lacks
 __must_hold(&m->job_mutex) or __must_hold_shared(&m->job_mutex)
Message-ID: <20270101013858.JbJWPqoV-lkp@intel.com>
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
head:   4282ca8931bb8199f569bb2bb46752b22b6b31f4
commit: 78dcd686da6d0988b665291339f88ad522be911e drm/xe: Centralize migration fence updates
date:   5 weeks ago
config: x86_64-randconfig-2100-20261228 (https://download.01.org/0day-ci/archive/20270101/20270101013858.JbJWPqoV-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 78dcd686da6d ("drm/xe: Centralize migration fence updates")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101013858.JbJWPqoV-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/gpu/drm/xe/xe_migrate.c:280:1-20: xe_migrate_ulls_enabled() asserts &m->job_mutex is held but lacks __must_hold(&m->job_mutex) or __must_hold_shared(&m->job_mutex)
   drivers/gpu/drm/xe/xe_migrate.c:286:1-20: xe_migrate_ulls_toggle_enable() asserts &m->job_mutex is held but lacks __must_hold(&m->job_mutex) or __must_hold_shared(&m->job_mutex)
>> drivers/gpu/drm/xe/xe_migrate.c:292:1-20: xe_migrate_fence_set() asserts &m->job_mutex is held but lacks __must_hold(&m->job_mutex) or __must_hold_shared(&m->job_mutex)
   drivers/gpu/drm/xe/xe_migrate.c:671:1-20: __xe_migrate_job_push() asserts &m->job_mutex is held but lacks __must_hold(&m->job_mutex) or __must_hold_shared(&m->job_mutex)
   drivers/gpu/drm/xe/xe_migrate.c:693:1-20: xe_migrate_job_push() asserts &m->job_mutex is held but lacks __must_hold(&m->job_mutex) or __must_hold_shared(&m->job_mutex)

vim +292 drivers/gpu/drm/xe/xe_migrate.c

   289	
   290	static void xe_migrate_fence_set(struct xe_migrate *m, struct dma_fence *fence)
   291	{
 > 292		lockdep_assert_held(&m->job_mutex);
   293		dma_fence_put(m->fence);
   294		m->fence = dma_fence_get(fence);
   295	}
   296	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
