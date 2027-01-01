Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798774657;
	b=FxiYqyuTLcP4/ZxqlVJVeXqOJZS8B9h7xM4MR0UY0Bigi+R2qjrm0Zn8av7Y86qaxT0o
	 HBpxi+2bx9d7h7Oq84+lzY1Yf3egRTmipYbeX8Nv3ogflqp0K2UW8NHmrbVyS2iWSLzAP
	 908UPJuxBJKoqIaac0WxiywWhwQPBLwPj5UoWF7znX8xifPsYzbmqB08H+IE02R2h8Z0e
	 Uq58+1IuIfK23/5u7czN2LxNZdlC0VJOUDFFc9PBRmUhEPzbuzfb+NolRzQFgYlfqmMgE
	 L9Y8W5e76GiO9aksdEdO02+cPyZQFIozU5/GymrZxNwKqPikv6P6Wn4yNFoEc0jqUng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798774657;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:Cc:
	 Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=pPPErlobb1du8SSMp5KBkDYK5s5mKJHET9lW9EK390s=;
	b=wK681r+kBzqCwU16UncqJIVDAtABBo4PUgo2B655ffRT7Dt1pt4IwGj8u7rjQ2C1Zxo7
	 +5j0B4hoMsX/rrWiIuAQBagDKe7CuYtqy3PmH0eupkC3LSFeXB2bbJZVqyEzDSVJxfoTp
	 +82797eX/epMvPt4fpeZtPQLoeOBE6ZO4EKOsBbSO6GVLcnNVdH2wpPhj23/DXZ5f0UBS
	 Hx2t5y5hDAYEjFJyyd0jyM9b0Se8iZUExqoN4/GONzP3pq3hg/ZFU4QgZoQuSWGzkcnes
	 NsfyZOVZyNdvlKDBV3zqXbQEt4Cb2Mu+R21C8uun73lykGq8IURuYBzWOuHNYdDRxAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S9jAMA3c;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9670D606A688
	for <oe-kbuild-all@lists.linux.dev>; Fri,  1 Jan 2027 03:37:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9670D606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S9jAMA3c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798774656; x=1830310656;
  h=date:from:cc:subject:message-id:mime-version;
  bh=pPPErlobb1du8SSMp5KBkDYK5s5mKJHET9lW9EK390s=;
  b=S9jAMA3cMxXnlWifr9JthXj0vITNSrZfkM5ULWkIfrcRzbN/N69hwv38
   MoQvD//0XNT4xS1iRiIpbA/b3NxT+uNscBBti6FwbGugnmQI4ihlzX17E
   Q/jwCuru6utl1QkMdy5CNObSeVAlZ82PWXz06HQd7arDYI/tve8wygZ/6
   j52fBqucnH4MewxMXJuvBC9g5qZ08MkxPvkI4+2uHCxgtgbSL0cWd9MD4
   wdXrU58WgKw1rWj5hxt2Y8nPa9K0i6rrvI49cGUuqKIAiFepYZV2njJW7
   f+PLQgcvIQ0388ra93xzwQ41nxAL798dw5Lk/VLH41BlumdNJQarpjSis
   A==;
X-CSE-ConnectionGUID: O7joIiNzTsGS6nctcjd5Fg==
X-CSE-MsgGUID: 7pjB5QhlTiGvNKjitdtRtA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7685923"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7685923"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 19:37:34 -0800
X-CSE-ConnectionGUID: GGRXTvqzTE+mLL/0Oy1TyQ==
X-CSE-MsgGUID: mTfvj44CQGGVvMn1KtnC6A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="21052942"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 31 Dec 2026 19:37:33 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjTSN-000000000n2-1wft;
	Fri, 01 Jan 2027 03:37:31 +0000
Date: Fri, 01 Jan 2027 04:37:19 +0100
From: kernel test robot <lkp@intel.com>
Cc: oe-kbuild-all@lists.linux.dev,
 "Piotr =?utf-8?Q?Pi=C3=B3rkowski"?= <piotr.piorkowski@intel.com>,
 Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
Subject: [linux-next:master 23159/24534]
 drivers/gpu/drm/xe/xe_sriov_pf_provision.c:232:1-20: pf_enum_modes() asserts
 xe_sriov_pf_master_mutex(xe) is held but lacks
 __must_hold(xe_sriov_pf_master_mutex(xe)) or
 __must_hold_shared(xe_sriov_pf_master_mutex(xe))
Message-ID: <20270101042843.U6rltdBS-lkp@intel.com>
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
commit: 376f57a719cf284fd365069fbb4b9bb1099f867b [23159/24534] drm/xe/pf: Enumerate provisioning modes
config: x86_64-randconfig-2100-20261228 (https://download.01.org/0day-ci/archive/20270101/20270101042843.U6rltdBS-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101042843.U6rltdBS-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/gpu/drm/xe/xe_sriov_pf_provision.c:53:1-20: pf_provision_vfs() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))
   drivers/gpu/drm/xe/xe_sriov_pf_provision.c:71:1-20: pf_unprovision_vfs() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))
   drivers/gpu/drm/xe/xe_sriov_pf_provision.c:133:1-20: pf_reprovision_default() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))
   drivers/gpu/drm/xe/xe_sriov_pf_provision.c:169:1-20: pf_reset_provisioning() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))
   drivers/gpu/drm/xe/xe_sriov_pf_provision.c:183:1-20: pf_change_mode() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))
>> drivers/gpu/drm/xe/xe_sriov_pf_provision.c:232:1-20: pf_enum_modes() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))
   drivers/gpu/drm/xe/xe_sriov_pf_provision.c:485:1-20: pf_bulk_apply_priority() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))

vim +232 drivers/gpu/drm/xe/xe_sriov_pf_provision.c

   227	
   228	static size_t pf_enum_modes(struct xe_device *xe, const char *names[], size_t size)
   229	{
   230		size_t count = 0;
   231	
 > 232		lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
   233	
   234		/* auto is always available */
   235		if (count < size)
   236			names[count] = mode_to_string(XE_SRIOV_PROVISIONING_MODE_AUTO);
   237		count++;
   238	
   239		/* custom is always available, as it can be selected explicitly */
   240		if (count < size)
   241			names[count] = mode_to_string(XE_SRIOV_PROVISIONING_MODE_CUSTOM);
   242		count++;
   243	
   244		count += xe_sriov_pf_profiles_enum_locked(xe, names ? names + count : NULL,
   245							  size > count ? size - count : 0);
   246	
   247		return count;
   248	}
   249	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
