Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798828134;
	b=t9zHDkxupwltTRVGsmST0XvOiIN6TDkiVTx0TD0bAqIlL9kghzcHdjcL4Z62C9atveWp
	 9/Iptpx+uoFAs15gUUdogKscyoaPZdBajtGHp7H6qW0CbIlggBupcofObP9mrQlskbaNb
	 WRJTEpIgX0QgryfO6+/d+OTRnmGfsxRhYS+btmE+N1UIBpjbTsuky1/YZN1xWo0Z8eXlb
	 8su10AzXA6/TDvasLMfFzkN5qwxLUtpmxcpCFEp1shvEyk8uE798DLJ8YLbyahboi2M+Z
	 l0ld7aIbC5yqqvnBCZsZWmN30umhn/1BTJojVz7iQqAv1H3jccjsV2MLAr0GSvkMC0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798828134;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=14q2tQOvFmWrsFfCH7+hxoifxDnpxOo3agaWEFbezCE=;
	b=YYRH8B9Q1ICzv9gmtBdeoKPdDB8YnZYxq8Gb5+Av61qDX5YYQy3k2shWYZwDsq4H6YUc
	 tffj7BYiwGAjr8I4y9IeMWEjCaWA6ueq7u9TNYW/cpGwxCM9+sD5+AYh5N8LEX/EASpLf
	 BV6njK/bzQYFhkqgdjzf4WK9+B+55GNBLSRIIpfdPUa2CnHa3HH36LDt4dAu/ZcTnvqy3
	 B4DcCG6ckZlfsLG5tR6J+/VPMb15WlhJGTJOmJzbNYduB6T9o/T0ajFQP8nKSHmf5dPIe
	 jDecVVg5XQanD1Ep+4xqHzgRzgoLXEv1NE6ZkB8+vY4YgljH9O2BxSN40FJAHWivYNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dljVX8rC;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBB21606A683
	for <oe-kbuild-all@lists.linux.dev>; Fri,  1 Jan 2027 18:28:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBB21606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dljVX8rC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798828134; x=1830364134;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=FtrpJXCFVPpBVRR9cBEKLI8x+OrtbrqOUuMFrmN8zh4=;
  b=dljVX8rCrpVn+JFCoftRe2tTBjXwY/OWsneD/EfYfbYXzTfuiy+KkIyo
   p4GEEq0pAd+FRQPhJVR3ouRE3wh+QQdb+RsB5CmsIzD1/Z6GrRrxbFuQb
   vzGOZ/d+FXmIEda42iejDXNjmTSaXmN2XWDidAybPG2izNcp7fbzZ9GJz
   mIMfyus/OT30IWhOAjH2y/Ip4tvR6iOg1gmt+5yYenPa/9XxaReAOUXfz
   FkUIRLngAnwsTBXy92RkRdzJnjHGC2YzYQHeerTF10fyCaPU1Ol58g1y/
   k0Saa/0TDoVVDJcLco9mce0UMQpFZRgUfMfPgu+3H+o/CVsPPda1duRL8
   g==;
X-CSE-ConnectionGUID: /CPqv1wSR8avVEcGSBTKZQ==
X-CSE-MsgGUID: TsKxYGYDRl6of6i3nlQwIg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="1335318"
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="1335318"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 10:28:53 -0800
X-CSE-ConnectionGUID: 6Wz2l0LPQYuItPnu8HV+TA==
X-CSE-MsgGUID: KAbaIJwySJipfxOBf4HF8g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="21603027"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 01 Jan 2027 10:28:51 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjhMv-00000000107-2Xhb;
	Fri, 01 Jan 2027 18:28:49 +0000
Date: Fri, 01 Jan 2027 19:28:26 +0100
From: kernel test robot <lkp@intel.com>
To: =?utf-8?Q?"Micha=C5=82?= Winiarski" <michal.winiarski@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: drivers/gpu/drm/xe/xe_sriov_packet.c:27:1-20:
 pf_pick_pending() asserts pf_migration_mutex(xe,vfid) is held but lacks
 __must_hold(pf_migration_mutex(xe,vfid)) or
 __must_hold_shared(pf_migration_mutex(xe,vfid))
Message-ID: <20270101192202.GUeUGZpm-lkp@intel.com>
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
head:   4282ca8931bb8199f569bb2bb46752b22b6b31f4
commit: 1ed30397c0b92b97381dbd11362fdbbf93e046d2 drm/xe/pf: Add support for encap/decap of bitstream to/from packet
date:   1 year, 2 months ago
config: s390-randconfig-r2101-20261230 (https://download.01.org/0day-ci/archive/20270101/20270101192202.GUeUGZpm-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 1ed30397c0b9 ("drm/xe/pf: Add support for encap/decap of bitstream to/from packet")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101192202.GUeUGZpm-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/xe/xe_sriov_packet.c:27:1-20: pf_pick_pending() asserts pf_migration_mutex(xe,vfid) is held but lacks __must_hold(pf_migration_mutex(xe,vfid)) or __must_hold_shared(pf_migration_mutex(xe,vfid))
>> drivers/gpu/drm/xe/xe_sriov_packet.c:37:1-20: pf_pick_descriptor() asserts pf_migration_mutex(xe,vfid) is held but lacks __must_hold(pf_migration_mutex(xe,vfid)) or __must_hold_shared(pf_migration_mutex(xe,vfid))
>> drivers/gpu/drm/xe/xe_sriov_packet.c:46:1-20: pf_pick_trailer() asserts pf_migration_mutex(xe,vfid) is held but lacks __must_hold(pf_migration_mutex(xe,vfid)) or __must_hold_shared(pf_migration_mutex(xe,vfid))

vim +27 drivers/gpu/drm/xe/xe_sriov_packet.c

    22	
    23	static struct xe_sriov_packet **pf_pick_pending(struct xe_device *xe, unsigned int vfid)
    24	{
    25		xe_assert(xe, IS_SRIOV_PF(xe));
    26		xe_assert(xe, vfid <= xe_sriov_pf_get_totalvfs(xe));
  > 27		lockdep_assert_held(pf_migration_mutex(xe, vfid));
    28	
    29		return &xe->sriov.pf.vfs[vfid].migration.pending;
    30	}
    31	
    32	static struct xe_sriov_packet **
    33	pf_pick_descriptor(struct xe_device *xe, unsigned int vfid)
    34	{
    35		xe_assert(xe, IS_SRIOV_PF(xe));
    36		xe_assert(xe, vfid <= xe_sriov_pf_get_totalvfs(xe));
  > 37		lockdep_assert_held(pf_migration_mutex(xe, vfid));
    38	
    39		return &xe->sriov.pf.vfs[vfid].migration.descriptor;
    40	}
    41	
    42	static struct xe_sriov_packet **pf_pick_trailer(struct xe_device *xe, unsigned int vfid)
    43	{
    44		xe_assert(xe, IS_SRIOV_PF(xe));
    45		xe_assert(xe, vfid <= xe_sriov_pf_get_totalvfs(xe));
  > 46		lockdep_assert_held(pf_migration_mutex(xe, vfid));
    47	
    48		return &xe->sriov.pf.vfs[vfid].migration.trailer;
    49	}
    50	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
