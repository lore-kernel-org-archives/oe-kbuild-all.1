Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556539;
	b=h6K16SEiU47WFRRHYls6OIDBS12g3TesRq+h//DS3+iYm5/frv7YpstJJSYR6qYHhCve
	 zjWYajScYQxS2cIbyW2a8HjKKzQ0arPWWni5FjIUTLq41sc9KWMD56hPwj3b4sN5Kj8lO
	 g9XV7Ro1Vku4yvrycE9ydEH7t1Y61ajWNb8AC8adeG5JENYbivoLsz1YFxag0Fivy/SCu
	 YwCv1+Jf9rvPPdTRskHzi9fBqF948vj2Z6ZZplFtfWrThvNILRMipE5mLd+bEWA7Shx99
	 UjqFeVhlpevvQQtmuhWcs/1b53IdJovbDnoQoqFV1ow2l47aTg62Cg0Q6B/2SadOvOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556539;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=9PuPPmExZv5PY41/CKRySLmpK5cYG7BlZ7RfgOqvr/Y=;
	b=0r8gjm2EqER/1nQyoN0ClF6rWqGFG/p4WmLFiJ8hG5HMb3WMNhks3lRP9jZBENZW5SB9
	 atreizHYvdzq1TWBS+zmqxvH3UCJcxHXrz86Rr6qsCDqqUMkEGzjIC/8VtZL51H7nV+xG
	 Dy8YNU8TolLzificFQj5YeZ+hE6qRakkTDGLQkKhudbuXrBUuzzEnKk6HM/0CMPnm3sN8
	 HclGmYWRmCtKyiBQsIJj9gkfn1W3r/Cls0ztcWm2OYDKRLUfI04Wbaq9bl425l8l3A3Us
	 dPhUkXf8b7Dot7OCIO3z2p52gX4F2AJfA5mmWiDRBdKduqP+SqVVauRdecxCWQ1JYgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="UkoWx3/K";
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C456606A684
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 11:28:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C456606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UkoWx3/K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556539; x=1828092539;
  h=date:from:to:cc:subject:message-id;
  bh=9PuPPmExZv5PY41/CKRySLmpK5cYG7BlZ7RfgOqvr/Y=;
  b=UkoWx3/KJzrpk/okJgzK4Pw99q3aW2ZGZ9diAlZR2DHkNh/aLLNdZcEp
   AF8GsMuKkFkX2JqxF1h6KUzZZWjB1VqF7RZ1tEKHYi7fw1HufiBF9jnpb
   3SF41VvELedbVW63YrwSwGyAseTS5ZBlJd7X/blaiH8fM8ZW4GH797KoC
   Gl2eGrK1k1p7o5PLXO0dGe055kPCaHnIBKfaSje8MtX/IET4uQ+dAhJvI
   dlCDqLpPod5aGC+EN8goW/qx9nF/Xgw56LffuilX55lnZj6yBvQpJxzoz
   RPweZdh7jmRKVF4Oq8/U7xaXMb4p6Gr17TXFG+j8MwKNIypICZ02swUBL
   Q==;
X-CSE-ConnectionGUID: 48lWKNebSCWabBfFxECkEQ==
X-CSE-MsgGUID: 6azMFlXiRjm5U4A1FtBDMA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5393298"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5393298"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:28:56 -0800
X-CSE-ConnectionGUID: F2a4c+XoSfm7ryn2jDZvtw==
X-CSE-MsgGUID: kWQxo1IjQuSnCuFAsUg36w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5930801"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 06 Dec 2026 03:28:54 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAQG-000000004vo-1W5F;
	Sun, 06 Dec 2026 11:28:52 +0000
Date: Sun, 06 Dec 2026 12:28:49 +0100
From: kernel test robot <lkp@intel.com>
To: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [kkdwivedi:reclaim-ext 181/195] mm/bpf_reclaim.c:671:16:
 error: incomplete definition of type 'struct mem_cgroup'
Message-ID: <20261205110013.AjxDxZnJ-lkp@intel.com>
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
config: s390-randconfig-2200-20261205 (https://download.01.org/0day-ci/archive/20261205/20261205110013.AjxDxZnJ-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205110013.AjxDxZnJ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261205110013.AjxDxZnJ-lkp@intel.com/

All errors (new ones prefixed by >>):

>> mm/bpf_reclaim.c:671:16: error: incomplete definition of type 'struct mem_cgroup'
     671 |         css_get(&memcg->css);
         |                  ~~~~~^
   include/linux/mm_types.h:37:8: note: forward declaration of 'struct mem_cgroup'
      37 | struct mem_cgroup;
         |        ^
   mm/bpf_reclaim.c:708:22: error: incomplete definition of type 'struct mem_cgroup'
     708 |         css_put(&scan->memcg->css);
         |                  ~~~~~~~~~~~^
   include/linux/mm_types.h:37:8: note: forward declaration of 'struct mem_cgroup'
      37 | struct mem_cgroup;
         |        ^
   2 errors generated.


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
