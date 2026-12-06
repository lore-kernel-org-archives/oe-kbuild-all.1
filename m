Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556601;
	b=F+Wh2Gi89BUr19LpxSlHUIsX8k7WQqZCrf+uWV0HCPqk8mnuGqGn+X6a4+HstOoWj6V5
	 NdpDzkUYnUcJlgbzNC5FkLUonO4V1rX201hNLoYQYa9sydO/kdAdD3rBXPXeLAY/iLPNb
	 RNAgb/x9u/vNaFNcv0KRrwTXXFORxdWR4waLlVJADiDaEnNBJNLtHTS9DHk99xu0Y2r2a
	 ctkw8FYZzAUn0iuXT6ktt5qxRm4MpS3FAi7yZLKT7CUH/bl34eQ2eP8cbSpYdl97jNlim
	 nAY7Vid4DQ4dboZVv/IIR+yJ2AXDIveA+PSoK6KHRlddMEVCCuqQajntI0DKzWHPIdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556601;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=25QN20dZeKD/Wca8k6fmwojaHFva5tlho9h3dKiRqqg=;
	b=b5jIkijWFB3OWZupNGhSLpb1mH79mVBuxX1lu9XzDypMsVbO+Uu7Ybwu3AnFqCkiNP1T
	 0OG4ol9gZBUaC/xI2ML0uNRrZ5f+y2WmFm0TEn5eQ9Jkb5vl/IZUjrLrAa5qLCP/Ybg9T
	 2ox/hfpEKSXQaTFwkd1/Jq3KyJRIvc0amVaja1cGzTPvZ459j6XQ3iIafJMFG/BG4ZONI
	 drI5GLl6jFufTQ9Avlq3Ud47CLgXLPZje4CYErNnQjOCCgycjcCc444DYXX+2EU6+A2AA
	 lFEACGo5eBWcBkLwhEKwE41AfbH08Eb3vRC+PW9MiiHNaALyLffq17LRw1pDn6s4KkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C3Lap4M2;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EC5B606A691
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 11:30:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EC5B606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C3Lap4M2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556601; x=1828092601;
  h=date:from:to:cc:subject:message-id;
  bh=25QN20dZeKD/Wca8k6fmwojaHFva5tlho9h3dKiRqqg=;
  b=C3Lap4M23dU4i74HYyz497ZRSRMIFxviwyqOcSZZR8K7icsGQ3uLUMez
   c+dbvPrhN9RoY2/XCzOK+SfAjkIj4RFLO/rVV6S/f5kGWQxjck29gyAT6
   ZusakGYP7vpUqAAuVJ7eYR3NvQC67kz3mEUI5AKvcpaSasPn2cu1sq4CK
   fQCZjuWEjUtJIzGizsYGKgeODkS3YTvCoxyqH7j3xT4bHqOq1InGWW4/L
   FEgH3u0+iK65dFojLv5iPG1cfv7qiOWiuLOYJYSdWCbq+Q86hRb3lEnnY
   D0vwyqhLXY6K7l02Q4XelA97fnNjUC4iDCrVSbm8rROnWytvltwbSQQqY
   Q==;
X-CSE-ConnectionGUID: AXWTLZ75QLmfhYtIYw81sQ==
X-CSE-MsgGUID: UVvWEqobR3S3rY+dVxWGcw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5455601"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5455601"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:29:58 -0800
X-CSE-ConnectionGUID: YXBVvi51S1+PBuQ33wTEew==
X-CSE-MsgGUID: PwWKq7qhTsK0U3CrfQENUQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14693651"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 06 Dec 2026 03:29:56 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaARG-000000004yo-1W8L;
	Sun, 06 Dec 2026 11:29:54 +0000
Date: Sun, 06 Dec 2026 12:28:53 +0100
From: kernel test robot <lkp@intel.com>
To: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [kkdwivedi:reclaim-ext 181/195] mm/bpf_reclaim.c:671:23:
 error: invalid use of undefined type 'struct mem_cgroup'
Message-ID: <20261205113957.3bxs1gHJ-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/kkdwivedi/linux reclaim-ext
head:   53f12513c74891e9f5f3a380e415fcf94ee164fc
commit: fa2ecade06ca01fe47b3cff79b51cf203cb28eaa [181/195] mm: Let a program request a scan, and say how long its lists are
config: s390-randconfig-2002-20261205 (https://download.01.org/0day-ci/archive/20261205/20261205113957.3bxs1gHJ-lkp@intel.com/config)
compiler: s390-linux-gcc (GCC) 15.3.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205113957.3bxs1gHJ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261205113957.3bxs1gHJ-lkp@intel.com/

All errors (new ones prefixed by >>):

   mm/bpf_reclaim.c: In function 'bpf_reclaim_request':
>> mm/bpf_reclaim.c:671:23: error: invalid use of undefined type 'struct mem_cgroup'
     671 |         css_get(&memcg->css);
         |                       ^~
   mm/bpf_reclaim.c: In function 'bpf_reclaim_scan_done':
   mm/bpf_reclaim.c:708:29: error: invalid use of undefined type 'struct mem_cgroup'
     708 |         css_put(&scan->memcg->css);
         |                             ^~


vim +671 mm/bpf_reclaim.c

   642	
   643	/**
   644	 * bpf_reclaim_request - make a request to reclaim from a memcg
   645	 * @memcg: the memcg
   646	 * @nr_pages: the pages to reclaim
   647	 * @swappiness: the swappiness of the scan, as for bpf_proactive_reclaim(). -1 is that of
   648	 *	the memcg.
   649	 * @list: the number of folios that the scan takes off the LRU at a time, see struct
   650	 *	bpf_reclaim_scan. A value above BPF_RECLAIM_LIST_MAX is brought down to it.
   651	 *
   652	 * The request is at the node "requested" of the path "reclaim_scan". The program runs its
   653	 * scan with bpf_reclaim_scan_run() and ends it with bpf_reclaim_scan_done().
   654	 *
   655	 * Returns the request, or NULL if there is no memory for it or @swappiness is not valid.
   656	 */
   657	__bpf_kfunc struct bpf_reclaim_scan *bpf_reclaim_request(struct mem_cgroup *memcg,
   658								 unsigned long nr_pages, int swappiness,
   659								 u32 list)
   660	{
   661		struct bpf_reclaim_scan *scan;
   662	
   663		if (!IS_ENABLED(CONFIG_MEMCG))
   664			return NULL;
   665		if (swappiness != -1 && swappiness != SWAPPINESS_ANON_ONLY &&
   666		    (swappiness < MIN_SWAPPINESS || swappiness > MAX_SWAPPINESS))
   667			return NULL;
   668		scan = kzalloc(sizeof(*scan), GFP_KERNEL);
   669		if (!scan)
   670			return NULL;
 > 671		css_get(&memcg->css);
   672		scan->memcg = memcg;
   673		scan->nr_to_reclaim = nr_pages;
   674		scan->swappiness = swappiness;
   675		scan->list = min(list, BPF_RECLAIM_LIST_MAX);
   676		return scan;
   677	}
   678	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
