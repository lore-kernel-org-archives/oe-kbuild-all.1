Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797174813;
	b=4UOLE8IZkjsB2V4QS2GJC9xmcgcjrMYH49mdd6YIiLqe+IpgYQwzl9Tn/EgiCYvl9z3z
	 6TfWLK+ZSoPji3LcMC/9tWTIFaxESpN+SYD4DISZcfM2foAM1IG4M1vI38swjYD8RWZql
	 n8vr8knJbj7b6GjOn4bCXQ7hcY9TGKa14pqOMrAZtDtdYMaAmzTX+B/Nm0k22FUneUTvA
	 kxAKX7UNGQiLqUpsUyYgNp2YQzZV0KZi9j8SnMcHG/nFobV8CjrMOsXkF2gyoHIV7B3pe
	 Dk2PSXMBqZegNLUZH2Q5qV0JMEiNxSqDrlAA9lZI4jmfD4eJt8ZjuEquAuJ+OW/GcTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797174813;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=IzAZNi2e2mGFprp00aNceez22bkwrZ0UJS/jheC+VQM=;
	b=Rqqiuq/l5PFxSwbuqbQjP4EwZtKYzGh7uTVhzz1skGtwvLcYarEYKLmmAC45vnk5Lvp4
	 1tRO/GsELs2J/aMKn77SEikAQoTX+ob5nii7KNWndpodblzOPr50wgmu9meCQUqRq7g7e
	 vq8f6cxg1wWsKaFN9jlTfmih+o1lkIVFaNp4QM+qrizqYaUhsBDHOnLv6jk8dOUbaydOu
	 oqtiIOC37ZOfrhIzFCROM5RgmeM349UYvGU3nxSY1Qj5/wZQW5dzdhcBysTcfeIjSbLCJ
	 wiQgBahQKNtn5XogaFeqYFtTlouBImj0ekBlzh3B0MGcHoKeu+sCZGp18o3eHrjXF7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jO1pbEVE;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83025606A327
	for <oe-kbuild-all@lists.linux.dev>; Sun, 13 Dec 2026 15:13:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83025606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jO1pbEVE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797174812; x=1828710812;
  h=date:from:to:cc:subject:message-id;
  bh=IzAZNi2e2mGFprp00aNceez22bkwrZ0UJS/jheC+VQM=;
  b=jO1pbEVEhpb5yO3ToBbeUtrnzhsN4CQN7ldymgnnR9Uw6WEB9adFGxM7
   qx5XiFTS8A5kAlFyJnDd7Dmez5bOpqpzMdC6+rPrsi1NFoGcppzTr+sZb
   D4JEZRdY8NJnUcJNn9uUFM05YEMaSZQcWOneBZXRDo2q+eASc/fMJmFM1
   DXlzCJLdadxRECPt43LFQY68mG75DZJXsRMPvTWDMaQhr9e0JF8Sl7Cvp
   8NMTycPCCDenDvPuBjlvFZREmKs8XAGROHKLfppa73/6FvaxKPQWLE+zd
   coy0IYxuTWUvhis1ClXmrbWHSe9nl7ashDsFTo+iOimJDoDuf5fq4OnBS
   w==;
X-CSE-ConnectionGUID: QDsiqb5tQjOrfNybM2EHmQ==
X-CSE-MsgGUID: nho0x1s+SJSCIGSZs48xUg==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6322091"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6322091"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 07:13:31 -0800
X-CSE-ConnectionGUID: WWC2+VynSFu2XRSNNXjN1Q==
X-CSE-MsgGUID: k7tktI7DR6qMA/byrmk/bA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="18366912"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 13 Dec 2026 07:13:29 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xclGR-000000002ZJ-1Tif;
	Sun, 13 Dec 2026 15:13:27 +0000
Date: Sun, 13 Dec 2026 16:13:00 +0100
From: kernel test robot <lkp@intel.com>
To: Chao Yu <chao@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Jaegeuk Kim <jaegeuk@kernel.org>, Zhiguo Niu <zhiguo.niu@unisoc.com>
Subject: fs/f2fs/cache.c:147:5-24: WARNING: atomic_dec_and_test
 variation before object free at line 148.
Message-ID: <20261213160737.eZuofudG-lkp@intel.com>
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
head:   09a36f3815fa2b8b490d085bd52abe1817fe9b25
commit: 4e80250bcfbc689efc6fd4d1b4e9d581ac3a7ea1 f2fs: cache: implement metadata cache
date:   3 months ago
config: hexagon-randconfig-r2109-20261212 (https://download.01.org/0day-ci/archive/20261213/20261213160737.eZuofudG-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 46df0d77dc500b16a9688600632595f2523acea4)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 4e80250bcfbc ("f2fs: cache: implement metadata cache")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261213160737.eZuofudG-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> fs/f2fs/cache.c:147:5-24: WARNING: atomic_dec_and_test variation before object free at line 148.

vim +147 fs/f2fs/cache.c

   143	
   144	static bool f2fs_cache_put(struct f2fs_cached_block *entry)
   145	{
   146		WARN_ON_ONCE(!f2fs_cache_refcount(entry));
 > 147		if (atomic_dec_and_test(&entry->refcount)) {
 > 148			f2fs_free_cache(entry);
   149			return true;
   150		}
   151		return false;
   152	}
   153	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
