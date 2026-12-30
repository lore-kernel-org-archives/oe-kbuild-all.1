Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647068;
	b=lHabME6Id7cphXsXueUyiZM43k7okNig0Wt3YuKBq448MPWpFbD5XFLFHVOCNQxhoSu2
	 qG9UC/dfVSNqtEyp3orgRzz+MgyX6Fbs2+UeW5lH6iu0QfFQIvw0SYHI0+gyJKr6uGpV8
	 1BAP0VNYZwgq64QMp8CD1yHTH9r/mp06DvE3mfT14rfO4PVoDkLIV4+82btsOyGCraYz7
	 OSC5vFi2wseWu7gVPG1DAvZVeYUr71kUCkY5+/v84DrezmF9dPcD2DOI2BzV8W9qREQVu
	 skuzoksFqNKfaS7D8x2jkoCtMzxDkr4Hmoq5wFQ5mn8ITxzKLv01VxMLmEhWVthQnlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647068;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=5KZX9+z9f3MN4sNZLd1O5dSnAsYfROPWYXj5RtcwNaA=;
	b=f+Pr9UF3wHPuQ6yQdo3gae6xXdJNir4r6fh8O57xFG2Ex2BXYoEgLO31y+Y+NvNRrqEb
	 nA8K2aKDnDHjl9iDHKRIsEl8IlDZpPKIm+OvQQc16OI4DU7/bUJv/QPr2UffTxkxalzDn
	 uhKAbFhoxDCeevFi6J1gfITVenFzdxpHyxGH6F4NQNl0G/dkIRCSQ3iVEkZNs/rsSG8K+
	 BSvWKgB0SPox09t4xy8ZN/jmWE/wCbwGLFSYeXTXGBJNQBYXYWKW2Fyqz3EDcyv3TpUCG
	 jraRfYc3VeMhulX4Nj9rCWEaxPn9VEkHDsrnk2rUQr/7amttbvIl0uiIfBI4G8o4Jsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TJa8iP4F;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0179606A684
	for <oe-kbuild-all@lists.linux.dev>; Wed, 30 Dec 2026 16:11:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0179606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TJa8iP4F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798647068; x=1830183068;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=5KZX9+z9f3MN4sNZLd1O5dSnAsYfROPWYXj5RtcwNaA=;
  b=TJa8iP4FZlO6DZHc9UxmJNzx+vNe19WWkqAUUAZYYXerNgGWMKO2wYLh
   e706MeOc7ZjA8e40vWUBthVkl8BSHoYrCGgHnGn29yvZ4HZef68mQuZWj
   y1JDWVCTjw+H35ftYwz9A37T7EZ33+G8eop4VKStCJLAU85S4MbyANGdI
   xbLMPoyku6/tFSqeQ5THto8aZjdP167NUfMvNeh8zWAcySNUPpeUBzIdp
   cvsZDppLsWm/ptnimVKAY/JIkTVB28ip4g8duyIE3fhI33R6gIMsyoq8i
   rJkNT8XFuou02kSbWEqBwifQnKp79ioTSlQSM9oGD1UgidiKNWU0OG/EY
   w==;
X-CSE-ConnectionGUID: CeH9p1NDRJGtMxDUGZczKA==
X-CSE-MsgGUID: G1Xm1k5IRWakEOI7Y+unog==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7465596"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7465596"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 08:11:07 -0800
X-CSE-ConnectionGUID: SzRRJX2iR22IXdOhyz8VAQ==
X-CSE-MsgGUID: kcNKkwx5T6KTaBgptvUQRA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="17386862"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa002.fm.intel.com with ESMTP; 30 Dec 2026 08:10:58 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiwGO-000000004fd-2YtO;
	Wed, 30 Dec 2026 16:10:56 +0000
Date: Wed, 30 Dec 2026 17:10:02 +0100
From: kernel test robot <lkp@intel.com>
To: "Piotr =?utf-8?Q?Pi=C3=B3rkowski"?= <piotr.piorkowski@intel.com>
Cc: oe-kbuild-all@lists.linux.dev,
 Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Subject: [linux-next:master 20980/24534]
 drivers/gpu/drm/xe/xe_guc_db_mgr.c:66:1-20: dbm_used_usable() asserts
 dbm_mutex(dbm) is held but lacks __must_hold(dbm_mutex(dbm)) or
 __must_hold_shared(dbm_mutex(dbm))
Message-ID: <20261230170601.G9wJayFc-lkp@intel.com>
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
commit: 58bc581e7ecbda54250a3fd1eb838e709f870486 [20980/24534] drm/xe/guc: Split GuC doorbells manager into usable and shareable pools
config: parisc-randconfig-r2108-20261229 (https://download.01.org/0day-ci/archive/20261230/20261230170601.G9wJayFc-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 8.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261230170601.G9wJayFc-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/xe/xe_guc_db_mgr.c:66:1-20: dbm_used_usable() asserts dbm_mutex(dbm) is held but lacks __must_hold(dbm_mutex(dbm)) or __must_hold_shared(dbm_mutex(dbm))
>> drivers/gpu/drm/xe/xe_guc_db_mgr.c:73:1-20: dbm_used_shareable() asserts dbm_mutex(dbm) is held but lacks __must_hold(dbm_mutex(dbm)) or __must_hold_shared(dbm_mutex(dbm))
>> drivers/gpu/drm/xe/xe_guc_db_mgr.c:205:1-20: dbm_reserve_chunk_shareable_locked() asserts dbm_mutex(dbm) is held but lacks __must_hold(dbm_mutex(dbm)) or __must_hold_shared(dbm_mutex(dbm))
   drivers/gpu/drm/xe/xe_guc_db_mgr.c:247:1-20: dbm_reserve_chunk_locked() asserts dbm_mutex(dbm) is held but lacks __must_hold(dbm_mutex(dbm)) or __must_hold_shared(dbm_mutex(dbm))
   drivers/gpu/drm/xe/xe_guc_db_mgr.c:275:1-20: dbm_release_chunk_locked() asserts dbm_mutex(dbm) is held but lacks __must_hold(dbm_mutex(dbm)) or __must_hold_shared(dbm_mutex(dbm))
>> drivers/gpu/drm/xe/xe_guc_db_mgr.c:292:1-20: dbm_release_chunk_in_range_locked() asserts dbm_mutex(dbm) is held but lacks __must_hold(dbm_mutex(dbm)) or __must_hold_shared(dbm_mutex(dbm))
>> drivers/gpu/drm/xe/xe_guc_db_mgr.c:415:1-20: dbm_print_range_locked() asserts dbm_mutex(dbm) is held but lacks __must_hold(dbm_mutex(dbm)) or __must_hold_shared(dbm_mutex(dbm))
>> drivers/gpu/drm/xe/xe_guc_db_mgr.c:431:1-20: dbm_print_locked() asserts dbm_mutex(dbm) is held but lacks __must_hold(dbm_mutex(dbm)) or __must_hold_shared(dbm_mutex(dbm))

vim +66 drivers/gpu/drm/xe/xe_guc_db_mgr.c

    63	
    64	static unsigned int dbm_used_usable(struct xe_guc_db_mgr *dbm)
    65	{
  > 66		lockdep_assert_held(dbm_mutex(dbm));
    67	
    68		return bitmap_weight(dbm->bitmap, dbm->usable);
    69	}
    70	
    71	static unsigned int dbm_used_shareable(struct xe_guc_db_mgr *dbm)
    72	{
  > 73		lockdep_assert_held(dbm_mutex(dbm));
    74	
    75		return bitmap_weight(dbm->bitmap, dbm_total(dbm)) -
    76		       bitmap_weight(dbm->bitmap, dbm_shareable_start(dbm));
    77	}
    78	
    79	static void __fini_dbm(struct drm_device *drm, void *arg)
    80	{
    81		struct xe_guc_db_mgr *dbm = arg;
    82		unsigned int weight;
    83	
    84		mutex_lock(dbm_mutex(dbm));
    85	
    86		weight = bitmap_weight(dbm->bitmap, dbm_total(dbm));
    87		if (weight) {
    88			struct drm_printer p = xe_gt_info_printer(dbm_to_gt(dbm));
    89	
    90			xe_gt_err(dbm_to_gt(dbm), "GuC doorbells manager unclean (%u/%u)\n",
    91				  weight, dbm_total(dbm));
    92			dbm_print_locked(dbm, &p, 1);
    93		}
    94	
    95		bitmap_free(dbm->bitmap);
    96		dbm->bitmap = NULL;
    97		dbm->usable = 0;
    98		dbm->shareable = 0;
    99	
   100		mutex_unlock(dbm_mutex(dbm));
   101	}
   102	
   103	static int dbm_init(struct xe_guc_db_mgr *dbm, unsigned int usable, unsigned int shareable)
   104	{
   105		bool overlap = usable > GUC_NUM_DOORBELLS - shareable;
   106		unsigned int total;
   107		int ret;
   108	
   109		if (usable > GUC_NUM_DOORBELLS || shareable > GUC_NUM_DOORBELLS)
   110			return -ERANGE;
   111	
   112		dbm_assert(dbm, !dbm->bitmap);
   113		dbm_assert(dbm, !shareable || IS_SRIOV_PF(dbm_to_xe(dbm)));
   114		total = overlap ? GUC_NUM_DOORBELLS : usable + shareable;
   115	
   116		if (!total)
   117			goto done;
   118	
   119		dbm->bitmap = bitmap_zalloc(total, GFP_KERNEL);
   120		if (!dbm->bitmap)
   121			return -ENOMEM;
   122	
   123		dbm->usable = usable;
   124		dbm->shareable = shareable;
   125	
   126		ret = drmm_add_action_or_reset(&dbm_to_xe(dbm)->drm, __fini_dbm, dbm);
   127		if (ret)
   128			return ret;
   129	done:
   130		xe_gt_dbg(dbm_to_gt(dbm), "using %u doorbell%s, %u doorbell%s shareable with VFs\n",
   131			  dbm->usable, str_plural(dbm->usable),
   132			  dbm->shareable, str_plural(dbm->shareable));
   133		return 0;
   134	}
   135	
   136	/**
   137	 * xe_guc_db_mgr_init() - Initialize GuC Doorbells Manager.
   138	 * @dbm: the &xe_guc_db_mgr to initialize
   139	 * @count: number of doorbells to manage
   140	 *
   141	 * The bare-metal or PF driver can pass ~0 as &count to indicate that all
   142	 * doorbells supported by the hardware are available for use.
   143	 *
   144	 * Return: 0 on success or a negative error code on failure.
   145	 */
   146	int xe_guc_db_mgr_init(struct xe_guc_db_mgr *dbm, unsigned int count)
   147	{
   148		if (count == ~0)
   149			count = GUC_NUM_DOORBELLS;
   150	
   151		return dbm_init(dbm, count, 0);
   152	}
   153	
   154	/**
   155	 * xe_guc_db_mgr_max_shareable() - Get maximum number of shareable GuC doorbells.
   156	 * @dbm: the &xe_guc_db_mgr to query
   157	 *
   158	 * Return: maximum number of GuC doorbells that can be shared with VFs.
   159	 */
   160	unsigned int xe_guc_db_mgr_max_shareable(struct xe_guc_db_mgr *dbm)
   161	{
   162		return dbm->shareable;
   163	}
   164	
   165	static unsigned int dbm_find_last_zero_area_in_range(unsigned long *bitmap,
   166							     unsigned int range_start,
   167							     unsigned int range_end,
   168							     unsigned int count)
   169	{
   170		unsigned int found = range_end;
   171		unsigned int rs, re;
   172	
   173		for_each_clear_bitrange(rs, re, bitmap, range_end) {
   174			unsigned int start = max(rs, range_start);
   175			unsigned int end = min(re, range_end);
   176			unsigned int range;
   177	
   178			if (start >= end)
   179				continue;
   180	
   181			range = end - start;
   182			if (range < count)
   183				continue;
   184	
   185			found = start + (range - count);
   186		}
   187	
   188		return found;
   189	}
   190	
   191	static int dbm_check_quota(unsigned int used, unsigned int count,
   192				   unsigned int spare, unsigned int limit)
   193	{
   194		return used + count + spare > limit ? -EDQUOT : 0;
   195	}
   196	
   197	static int dbm_reserve_chunk_shareable_locked(struct xe_guc_db_mgr *dbm, unsigned int count,
   198						      unsigned int spare)
   199	{
   200		unsigned int shareable_start = dbm_shareable_start(dbm);
   201		unsigned int total = dbm_total(dbm);
   202		int id;
   203	
   204		dbm_assert(dbm, count);
 > 205		lockdep_assert_held(dbm_mutex(dbm));
   206	
   207		if (!dbm->shareable)
   208			return -ENODATA;
   209	
   210		if (shareable_start < dbm->usable)
   211			id = dbm_find_last_zero_area_in_range(dbm->bitmap, shareable_start, total, count);
   212		else
   213			id = bitmap_find_next_zero_area(dbm->bitmap, total, shareable_start, count, 0);
   214	
   215		if (id >= total)
   216			return -ENOSPC;
   217	
   218		/*
   219		 * Spare is meaningful only for doorbells that are shared between usable
   220		 * and shareable pools. Only doorbells taken from the overlapping part
   221		 * reduce PF usable capacity, so a chunk located entirely in the
   222		 * VF-exclusive part (or any chunk from non-overlapping pools) is never
   223		 * limited by the spare.
   224		 */
   225		if (spare && id < dbm->usable) {
   226			unsigned int need_overlap = min(id + count, dbm->usable) - id;
   227			int err;
   228	
   229			err = dbm_check_quota(dbm_used_usable(dbm), need_overlap, spare, dbm->usable);
   230			if (err)
   231				return err;
   232		}
   233	
   234		bitmap_set(dbm->bitmap, id, count);
   235	
   236		return id;
   237	}
   238	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
