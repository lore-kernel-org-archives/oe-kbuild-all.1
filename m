Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798601565;
	b=n66GQv1rUiearTVZQMfA6d3C2a9tShjhs5WzV67XMWSXqUDaTCR8+fvjuypvUnVnMzX7
	 nzLuLpbuEkAv8sDMQeUWDOZkzuar14f4zNoSJHV1mNcL5Vbg8TtYd3joJ6cBbyI7zNfll
	 0/1Zr/FNfs1ByebPtb4vjq0OGQkzyl2XiMPrMJfkUucCcXrmDMkjCI4WS9odr+QzbbtBo
	 6niKv+OQsJkp/g0dj2wNQYkyoXazQlZ/1Af1NZAym7bXxbw7RlKPasVtsV7JCk/E6xeuI
	 /FMlX+d/BiKD67Gfy9Ndz+qzS+3IdNwIqN8B2nXo521iGPuygwATaGRWGKR2lkWpwiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798601565;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:Cc:
	 Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=On6vh/x0Btjpi+f8W5PUFduQQyTZDHHKdxhbPBwNeKs=;
	b=bL35Wxi2MmiXnSZTybIXylBgltAX5cOekyfBSFnxiG8iL0bz5S38HGMf4eCcvM8WuBcF
	 BEKvCddPfleU9wtoQo2uqqc+S95KBcywID40LCFzSSU8+xoH7lKrqui3ibUY/Eg15ze1t
	 K4vO2+efEmWr4f0nvBbJmJBJMF1+bWYVCrTQAJCze/XC0GPJq/4+pu9c3zECmi9mNm+Ea
	 iW9xYIcC3yvq7F89yP3wT6dSGnPnwLMKCdp4z+tQuar1i6RVoOMigfZS/9zCABMmftzu6
	 Ry1zXRniwlEgYP1YDIePcefNR69E70D6qeyVcCoH34V/dGZOYTZlwwYI0YKOqVDzZHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mEomPJGz;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE839606A31F
	for <oe-kbuild-all@lists.linux.dev>; Wed, 30 Dec 2026 03:32:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE839606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mEomPJGz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798601565; x=1830137565;
  h=date:from:cc:subject:message-id:mime-version;
  bh=On6vh/x0Btjpi+f8W5PUFduQQyTZDHHKdxhbPBwNeKs=;
  b=mEomPJGz7MeFCDNbTZJkOXATLtGInMDqPanue+4hYexnaBD2WPCZYLlq
   /0ZIJBmly/f2RxCzb1fsvsRV70P7fLqfnVmmTTHA8fnX7RFccm67MZp8I
   z9Nm4KFGxGS2IknZ5Un0rifXjvu1w267zs6LzIDmvzcZuSRAHOl0eHgQA
   1Et/mYKK1VbF0487R2SzfPuywhNuKyjogk2CARRHftT7hTqugvkOBYtFT
   w8/DdsRYYNF/hyBqg9pgj5hngPihOnuU1/5L9fgq6g+5zWPD3YqSQJQ27
   R5tPdE29fGBUMGUFtglnwNfCL9QyAKrE/QzbEj2nuv/cRk9AVjHGOE7DG
   g==;
X-CSE-ConnectionGUID: Z4hQu2jxROu4X8vmk7+fjg==
X-CSE-MsgGUID: sQgciSa6ROGYiH0kDzzO3g==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7444664"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7444664"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 19:32:44 -0800
X-CSE-ConnectionGUID: B8Yg48TjTZyu4phuHMFcGQ==
X-CSE-MsgGUID: 1DcgrEKKSbm4Jx90ju4C7Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="20263816"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 29 Dec 2026 19:32:42 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xikQa-000000004UP-0K7V;
	Wed, 30 Dec 2026 03:32:40 +0000
Date: Wed, 30 Dec 2026 04:32:23 +0100
From: kernel test robot <lkp@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 "Piotr =?utf-8?Q?Pi=C3=B3rkowski"?= <piotr.piorkowski@intel.com>,
 Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
Subject: drivers/gpu/drm/xe/xe_sriov_pf_provision.c:159:1-20:
 pf_change_mode() asserts xe_sriov_pf_master_mutex(xe) is held but lacks
 __must_hold(xe_sriov_pf_master_mutex(xe)) or
 __must_hold_shared(xe_sriov_pf_master_mutex(xe))
Message-ID: <20261230042451.Y9Rjik3W-lkp@intel.com>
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
commit: 4af7fae27dc66125d4623a5bc27a6e981afbf4fb drm/xe/pf: Split the provisioning mode change function
date:   7 weeks ago
config: x86_64-randconfig-2100-20261228 (https://download.01.org/0day-ci/archive/20261230/20261230042451.Y9Rjik3W-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 4af7fae27dc6 ("drm/xe/pf: Split the provisioning mode change function")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261230042451.Y9Rjik3W-lkp@intel.com/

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
