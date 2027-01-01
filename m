Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798779638;
	b=LMWReHRCottrZvfeyGS530p1ZRG+iZiNOfja+aVRstsX/znXgsUtyBiVY8MEMN7wsila
	 b3ntqjzqimJoi7FjR9kcOYwtPQqe9PeDVIbLqtb+EHZR4+lHImxxxWLLxsb9exLkeUGhs
	 yUKoLkBIAJwbjtUqrljmn0ojxhXsQpZFsSseoWtI6wyWIyjoXzwirOCmhbLP382b1Ab5o
	 Lmja4pFnto+sYaI5qLBqGvr+QaU6AB2UadvVn60EUtqc8w5F03Q9ZeAiqm57HPzoGZT1j
	 Mi0v3GVV4UFhmCvgWzOLQmAWulEYP1LorrYz3np4JaMNXe3EJIrGvcZxeMbxJkN8x6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798779638;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:Cc:
	 Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=ZMxctp6jZpIeMsgOMfA09Z563FMvW/0Ua8Rkoqj8hF0=;
	b=ORhEjQfhnaG/I1R2po3iIiX//+B0CS2QKlwZfYPjgjcsnYaL6k75iZehbm2JVSecChgY
	 AbNhWjRfj78BosQXz0wvi415FxibgRgG0o1SknJ5EXuNJ4Aq29VPNtvNstdaf76UuSSGG
	 /XH1be/cUH6n1IiTryvP0C52ndnRWqt5l+trxNxSdQBzv47YOl/5MTqdilbbwMFcx4gVs
	 WNo4QmF//h5wlnu3v677DyDq/nA9umseA0g0L1hLoj7hgSc548Y8UFAoPwUS6JhJ26TaR
	 TQ42POX+4NGBqV3nRL+VXnvxMoT3zF8wEzFtxeemvdMoVCUak4HIp8begkb/rS8n/5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K7zXIWBt;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB695606A31F
	for <oe-kbuild-all@lists.linux.dev>; Fri,  1 Jan 2027 05:00:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB695606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K7zXIWBt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798779637; x=1830315637;
  h=date:from:cc:subject:message-id:mime-version;
  bh=ZMxctp6jZpIeMsgOMfA09Z563FMvW/0Ua8Rkoqj8hF0=;
  b=K7zXIWBt1EYQy4aZJAre9fHVk2aLBifW/9Pd9rh/x8YseKoJKqF0l5ya
   XHryxpS6WBA8NtUiniwBIFveYNxVoVKICSEJvB1ZqjnuJri/tKIQKIbGg
   5PQFbvjZYS9Kh0X2l9V9CvzeuK8SJ5C1F1c8gl9AoawoBCvociMRGXu6A
   AbuKf3jSknECjh9054HQWhvemd138GIF0fCAMlvYBkmaapcbGydtefNeJ
   5bRC2zplcc18bdeZ6U2W56aJojT6wY46PFmSwLqkZ9lNt/f84Xc0d12W7
   IrYjSH5MckYukSJstuEoVbwPHEBEmeGNBIRAlfJIl2Sg/ENVGJEqnVbDK
   A==;
X-CSE-ConnectionGUID: n2YItcUsT2yJZxyO8iJETQ==
X-CSE-MsgGUID: dn/zRNuURle7yZx8Np6nkQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7655049"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7655049"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 21:00:37 -0800
X-CSE-ConnectionGUID: gdv+OghyRsGiemSWk1BPPQ==
X-CSE-MsgGUID: GGcreMpdTXe5NbdEslItyw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="21340107"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 31 Dec 2026 21:00:35 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjUki-000000000o3-2Dru;
	Fri, 01 Jan 2027 05:00:32 +0000
Date: Fri, 01 Jan 2027 06:00:12 +0100
From: kernel test robot <lkp@intel.com>
Cc: oe-kbuild-all@lists.linux.dev,
 "Piotr =?utf-8?Q?Pi=C3=B3rkowski"?= <piotr.piorkowski@intel.com>,
 Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
Subject: [linux-next:master 23160/24534]
 drivers/gpu/drm/xe/xe_sriov_pf_provision.c:208:1-20: pf_set_mode() asserts
 xe_sriov_pf_master_mutex(xe) is held but lacks
 __must_hold(xe_sriov_pf_master_mutex(xe)) or
 __must_hold_shared(xe_sriov_pf_master_mutex(xe))
Message-ID: <20270101055803.2uxOJKZb-lkp@intel.com>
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

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   7fb701e686ca2395cb196a473617499557d0e56c
commit: 44c7865fffb8f9f003a14d83fa92fe6ea7fefed9 [23160/24534] drm/xe/pf: Provision VFs using VGPU profile
config: x86_64-randconfig-2100-20261228 (https://download.01.org/0day-ci/archive/20270101/20270101055803.2uxOJKZb-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101055803.2uxOJKZb-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/gpu/drm/xe/xe_sriov_pf_provision.c:63:1-20: pf_provision_vfs() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))
   drivers/gpu/drm/xe/xe_sriov_pf_provision.c:81:1-20: pf_unprovision_vfs() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))
   drivers/gpu/drm/xe/xe_sriov_pf_provision.c:158:1-20: pf_reprovision_default() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))
   drivers/gpu/drm/xe/xe_sriov_pf_provision.c:194:1-20: pf_reset_provisioning() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))
>> drivers/gpu/drm/xe/xe_sriov_pf_provision.c:208:1-20: pf_set_mode() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))
   drivers/gpu/drm/xe/xe_sriov_pf_provision.c:220:1-20: pf_change_mode() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))
   drivers/gpu/drm/xe/xe_sriov_pf_provision.c:269:1-20: pf_enum_modes() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))
   drivers/gpu/drm/xe/xe_sriov_pf_provision.c:525:1-20: pf_bulk_apply_priority() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))
>> drivers/gpu/drm/xe/xe_sriov_pf_provision.c:656:1-20: pf_provision_profile() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))

vim +208 drivers/gpu/drm/xe/xe_sriov_pf_provision.c

   205	
   206	static void pf_set_mode(struct xe_device *xe, enum xe_sriov_provisioning_mode mode, void *who)
   207	{
 > 208		lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
   209	
   210		if (mode != xe->sriov.pf.provision.mode)
   211			xe_sriov_dbg(xe, "mode %s changed to %s by %ps\n",
   212				     mode_to_string(xe->sriov.pf.provision.mode),
   213				     mode_to_string(mode), who);
   214		xe->sriov.pf.provision.mode = mode;
   215		xe->sriov.pf.provision.profile = NULL;
   216	}
   217	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
