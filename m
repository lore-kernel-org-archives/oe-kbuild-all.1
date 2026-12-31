Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717448;
	b=z1rGFWalTiliijLB4B4ueVS5izZYFnd3deknT6RW8O/t6I5leQoChlq4SRKnayqSfKHi
	 t4J40d9quUjAdJwaQFqU4PsFyOP5hjiJtlh1+sapE4DJeq0/VwO/n7ZTLrZfsEIStURDr
	 uOwb8Ych5cY8hyHf8ezPln3K/nsKWhAchCfe2Ln1evETQb71dP0uCNPj7XRae7909CZhG
	 h5mTBR/usZoAFaOXPIECQnan/yBV/IjZ5kJFb74/qpz2AjrO4USa8FZvFBTpk2u+jC0l4
	 VLjkZHSwiHM++Sno7b6y09W7gQF8DMO0DT7t3gQKUNYQXtQCajVYez0kq84xalf93WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717448;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=yT2WjzPrjy9AngNJ0RDJF1WcIwqIANOsYLYDyruU7/g=;
	b=5J88kZ3JdfwnTr5GsgsEf07uVTiEMSTWHeFjrIqlKQMqqhQqk7Z31syMXykDt2IzdK2F
	 fsNp4znD58iHgeRYDbLy3D0V3BamiTDiJ8PJf/T6CIT/ZxE0Ia4TP8YRere8QY/SEveFx
	 7Kt1Ly5vM7iEslKPr1R44VrlUpdlBZYFi8ipg84EvwVTqWh8/da+gFYMPpqcRmjn9cjbj
	 KWR4jiAiNhqYKhDkZt9/xjf2/E4mt1osgzlA2BTicCza5d82plWv1b7i+RjglzK84033p
	 BCJ3RZuvQbP1pfWnx2R80VubCCWZIXB71RJ0cEwpdRERC/TvBchzllmLw9OfRZsYDeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="IeEo30/k";
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D217606A68A
	for <oe-kbuild-all@lists.linux.dev>; Thu, 31 Dec 2026 11:44:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D217606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IeEo30/k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798717448; x=1830253448;
  h=date:from:to:cc:subject:message-id;
  bh=yT2WjzPrjy9AngNJ0RDJF1WcIwqIANOsYLYDyruU7/g=;
  b=IeEo30/ks5OxPg9eltpsubVPSrvEd45G4dr+02LWSzSXxI8UfSntKBz4
   ix4iijPoRBrMZPSirB5HKiFbLjN5AhSe37z/N/qcHWzrKhOylISqM05Pm
   PwLsffAykoV0KFpqXay1xUSgHcHSfndGspk2i710uprmP10L2OVXw4rhS
   mSE5XnSpXIivzxVjz4/BMfBM6DKyaS+RjjtER5WkEL93ud5eT6KyLdliP
   0/YW50uTjJHHf4bTI2+UDuxexQqY/o9LgiUpg/jjaePbmDPk6cT/vaXZw
   BLc1giuQd6ddeQ0gedFTRLeu+0p057XQoRa4wkZVR4oZjZ48t2cjnG8KP
   A==;
X-CSE-ConnectionGUID: vmqPCsRYQDmjCi+QuCuGtQ==
X-CSE-MsgGUID: KKKGR+4FT3W+NrW5/D9zrg==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7585705"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7585705"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 03:44:06 -0800
X-CSE-ConnectionGUID: N0H8yFSHQmSrp9LMje1USg==
X-CSE-MsgGUID: ydMQXMayQqaFzZoBkwTg8g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="20749225"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 31 Dec 2026 03:44:05 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjEZf-000000000QX-00jE;
	Thu, 31 Dec 2026 11:44:03 +0000
Date: Thu, 31 Dec 2026 12:43:27 +0100
From: kernel test robot <lkp@intel.com>
To: Tejas Upadhyay <tejas.upadhyay@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Matthew Brost <matthew.brost@intel.com>,
 Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Subject: drivers/gpu/drm/xe/xe_ttm_vram_mgr.c:232:1-20:
 xe_ttm_vram_retry_queued_pages() asserts &mgr->lock is held but lacks
 __must_hold(&mgr->lock) or __must_hold_shared(&mgr->lock)
Message-ID: <20261231124136.JH2QaVt4-lkp@intel.com>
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
head:   f69035c81d74357401522b7e4275fa6d7f482a85
commit: 7737f819e9f1a0cbd653e1a58bda4be18e0306b8 drm/xe/vram: Add VRAM page offline fault handler
date:   4 months ago
config: x86_64-randconfig-2100-20261228 (https://download.01.org/0day-ci/archive/20261231/20261231124136.JH2QaVt4-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 7737f819e9f1 ("drm/xe/vram: Add VRAM page offline fault handler")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231124136.JH2QaVt4-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/xe/xe_ttm_vram_mgr.c:232:1-20: xe_ttm_vram_retry_queued_pages() asserts &mgr->lock is held but lacks __must_hold(&mgr->lock) or __must_hold_shared(&mgr->lock)
>> drivers/gpu/drm/xe/xe_ttm_vram_mgr.c:682:1-20: xe_ttm_vram_page_already_processed() asserts &mgr->lock is held but lacks __must_hold(&mgr->lock) or __must_hold_shared(&mgr->lock)

vim +232 drivers/gpu/drm/xe/xe_ttm_vram_mgr.c

   216	
   217	/*
   218	 * Retry pending page-offline reservations.
   219	 *
   220	 * A reservation can fail because the blocks backing the bad page are still
   221	 * allocated: either the owning BO could not be purged, or the purge was
   222	 * pipelined and TTM handed the resource to a ghost object which frees it
   223	 * only once the move fences signal. Rather than giving up, entries stay on
   224	 * @queued_pages and are retried here every time VRAM blocks come back.
   225	 *
   226	 * Called with @mgr->lock held.
   227	 */
   228	static void xe_ttm_vram_retry_queued_pages(struct xe_ttm_vram_mgr *mgr)
   229	{
   230		struct xe_ttm_vram_offline_resource *pos, *n;
   231	
 > 232		lockdep_assert_held(&mgr->lock);
   233	
   234		list_for_each_entry_safe(pos, n, &mgr->queued_pages, queued_link) {
   235			if (xe_ttm_vram_buddy_alloc(mgr, pos->addr, pos->addr + PAGE_SIZE,
   236						    PAGE_SIZE, PAGE_SIZE, &pos->blocks,
   237						    GPU_BUDDY_RANGE_ALLOCATION, NULL,
   238						    &pos->used_visible_size)) {
   239				pos->status = XE_PAGE_RESERVE_FAIL;
   240				continue;
   241			}
   242			--mgr->n_queued_pages;
   243			list_del_rcu(&pos->queued_link);
   244			++mgr->n_offlined_pages;
   245			list_add_rcu(&pos->offlined_link, &mgr->offlined_pages);
   246		}
   247	}
   248	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
