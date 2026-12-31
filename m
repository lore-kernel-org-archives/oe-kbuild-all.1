Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798759050;
	b=W3Ff5LHYyuAbDntVjnwBvyS/K4q3V66LFS+OL7mlvN/pRhYlE7ubtXbkpCCJ7083X2Uo
	 1CGUuNLTGbj3fLHUur3aGcf9pQNjsHxJL4ddfwXp7J/ThXUSwxX2ngyjt8QLp5dJw8h6n
	 aDHcgomrG/P5EC8dpwwBS92ExLOlFkDiQusNZRRApGrNGlgULy6ZlwDcm1pqROdkjDMgm
	 SkTduvSbPf/0GKfeXSa9tfzDMmuNS94TuhM2N2cnltxHLVO+qz4lyYDjpKYCKk9j7VMku
	 KNnH+t9ZHHwxRSFZTLsxPFdrW1NgpgBJs8p5eE//eVtYGeF+r8EIHAIFkOSo+OAhf/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798759050;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:Cc:
	 Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=5MC19mwDDECP0n69aJmCwfKhpInAM1Bui4n+P9+Tzsg=;
	b=vJCW0MU6+Sl6u0NcQHADyqQaW1+Mgns7DYGTnG6tBNt9RjhNK2Z+pinIhLfuSRUsR+Q/
	 vM1vpCrnJjg8D+YCnl78pFK9y9OKirw63/UV1IiaXkCPSmuch51ivnpckOtdr1bGVbIRg
	 mxrW4MIYrKnE5Ocaow9KAlA8CTvgM6/9mUpEo728jF5MB+v3n8KAeGEseOHZhYRC5aicm
	 VKGBmkEqWwkNEpTVYZFBaLXcwjjR33pBE6QV4WgEKNcuNm/irx4LHDvqizTEYDZVgWqgQ
	 2OrkZVhtSXg6yO5bkFfU/UR+y054XkQyFRQA06mH8OZRcFgt4eqzV9o7nFzPZDAxfLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QZoYpwoT;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30E40606A31F
	for <oe-kbuild-all@lists.linux.dev>; Thu, 31 Dec 2026 23:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30E40606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QZoYpwoT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798759049; x=1830295049;
  h=date:from:cc:subject:message-id:mime-version;
  bh=5MC19mwDDECP0n69aJmCwfKhpInAM1Bui4n+P9+Tzsg=;
  b=QZoYpwoTSRvcWmSG7tBj4KfgUStj1owQlLKftt6TVvka/Dy+Th5IhSb/
   Z29b4n023Ldb/9lg3nLRCtyX6eWL0ZOsCIcKAteJtrdqdQynxUrDeYT4f
   wPdWeby26G2Al45uMUTGltktxhCvdSiLAhpW9zXrjna5vqs/NDWMpr7jj
   wOiegjRbccBaYy9wlJtrdlotqu/SkBbzdvPSLU+eg5pUx6hfoxBQcV7O7
   Ggh77oXl9tLkiaLyYmFvqkIoNFZ4gQq2HG9wHKaONvfjvZTKjOfmBf7pd
   4Vt75BfHde0pnTfk0iHdI/tCErrChZurb6+EB7+lw+z9scoxUgvWFV3j3
   A==;
X-CSE-ConnectionGUID: pGl3MnZrQOahZRmHjuA8dg==
X-CSE-MsgGUID: tnuMlHw5SGajm0MEGs7/RQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7602133"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7602133"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 15:17:29 -0800
X-CSE-ConnectionGUID: sAalMaVeSlOevyAyTbZo9A==
X-CSE-MsgGUID: WBBY92sMQSWBG55KsFoUsQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="22936146"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 31 Dec 2026 15:17:27 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjPOe-000000000gJ-3X8j;
	Thu, 31 Dec 2026 23:17:24 +0000
Date: Fri, 01 Jan 2027 00:17:00 +0100
From: kernel test robot <lkp@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 "Piotr =?utf-8?Q?Pi=C3=B3rkowski"?= <piotr.piorkowski@intel.com>,
 Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
Subject: drivers/gpu/drm/xe/xe_sriov_pf_provision.c:159:1-20:
 pf_change_mode() asserts xe_sriov_pf_master_mutex(xe) is held but lacks
 __must_hold(xe_sriov_pf_master_mutex(xe)) or
 __must_hold_shared(xe_sriov_pf_master_mutex(xe))
Message-ID: <20270101001600.K2tBXXWo-lkp@intel.com>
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
head:   60033c8dd82da88b3dc7bfdd0895dfcea7017078
commit: 4af7fae27dc66125d4623a5bc27a6e981afbf4fb drm/xe/pf: Split the provisioning mode change function
date:   7 weeks ago
config: x86_64-randconfig-2100-20261228 (https://download.01.org/0day-ci/archive/20270101/20270101001600.K2tBXXWo-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 4af7fae27dc6 ("drm/xe/pf: Split the provisioning mode change function")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101001600.K2tBXXWo-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/gpu/drm/xe/xe_sriov_pf_provision.c:43:1-20: pf_provision_vfs() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))
   drivers/gpu/drm/xe/xe_sriov_pf_provision.c:61:1-20: pf_unprovision_vfs() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))
   drivers/gpu/drm/xe/xe_sriov_pf_provision.c:123:1-20: pf_reprovision_default() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))
>> drivers/gpu/drm/xe/xe_sriov_pf_provision.c:159:1-20: pf_change_mode() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))
   drivers/gpu/drm/xe/xe_sriov_pf_provision.c:404:1-20: pf_bulk_apply_priority() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))

vim +159 drivers/gpu/drm/xe/xe_sriov_pf_provision.c

   156	
   157	static int pf_change_mode(struct xe_device *xe, enum xe_sriov_provisioning_mode mode, void *who)
   158	{
 > 159		lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
   160	
   161		if (mode == xe->sriov.pf.provision.mode)
   162			return 0;
   163	
   164		if (mode == XE_SRIOV_PROVISIONING_MODE_AUTO) {
   165			if (xe_sriov_pf_num_vfs(xe)) {
   166				xe_sriov_dbg(xe, "can't restore %s: VFs must be disabled!\n",
   167					     mode_to_string(mode));
   168				return -EBUSY;
   169			}
   170			pf_unprovision_all_vfs(xe);
   171		}
   172	
   173		xe_sriov_dbg(xe, "mode %s changed to %s by %ps\n",
   174			     mode_to_string(xe->sriov.pf.provision.mode),
   175			     mode_to_string(mode), who);
   176		xe->sriov.pf.provision.mode = mode;
   177		return 0;
   178	}
   179	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
