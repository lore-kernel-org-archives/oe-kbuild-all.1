Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798881670;
	b=ivX0v5wRKnr8IlG6cxnt5xcD30F1KVCZMxhcoQ+3MochYAqAuRe7Obri/qTUFNhrqKWQ
	 dMpRGDfkIuo0sIHm37+Qg/1KokCuNAtNct+dqZjhtuXA5zHSy9FTYrkze+HjFxkTi1xe+
	 fEo/iLZ67GV4UZVTdm9EdiF/BFIBxrB3+h2O65PUnVvhEd8/HAYnM+maCedzZ4TGvfd1h
	 dSLdhObN4tDNb//9r5j95aXZ3pE3kCVBaud7gQh025zL1owdM/L8VQJJ4hpH9xbyWi6WJ
	 e14obEc8T3lZCmvYQq1aMzdAmMj2TiylicF38Je8R9Mf5tOP2+2QkcCMkfodTVrgZ8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798881670;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=UocJxScX6yWHktASLkl3i/kZDtnSZUYfCyONXuYVzww=;
	b=OBfLBQ+n6qKsoaz6Qv0s527BKlDaJHusqPE87DLVCY4zKK1OlyPySuEHUSKrUsi14V05
	 lRcKUVFt1587LriEKoSqtKJputqq2sCnIMVNctwDtGgVH0JUx3kxIG6zg3n6fUHouPxFc
	 bPkvTui1ASlKYhKrEf8XfIFAId73tG2DydYO/z+AHyC7FmSAl4bfj8jkND3qRutJaJpK6
	 m7aB9KXACEj4Stcm74firI74eHXyhZ5oIWqu0+Clhzv96Bwq060VitU+o2VgFf03+hcxY
	 sQGYRHgJrFU42d2+nxb3dwTqs7Qcl+2yYFdVnJQUFJswvaD5VtMElks+AlFtj3N+PKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SfhbBoFA;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20364606A31F
	for <oe-kbuild-all@lists.linux.dev>; Sat,  2 Jan 2027 09:21:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20364606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SfhbBoFA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798881669; x=1830417669;
  h=date:from:to:cc:subject:message-id;
  bh=UocJxScX6yWHktASLkl3i/kZDtnSZUYfCyONXuYVzww=;
  b=SfhbBoFA7kxs80huLtf4E/8t+3xE07kdY+G85JmUzxiHu0GwoqQuSeEW
   1VnWf9P7mfh3fLjHdayqLgQNj+oEcZUxhjbOeOsZIxySjUh9ouFVmM/sV
   zukJ4uYjpTdCwiSyahuCBzd3NflxXgwKb5eEHBkltY3m5Pok+dL3pzVsx
   BMLNQyshwQ4MbSMXNZRqOzDupOfz9I7Ub7JFJgwk/nuY39jUNm6Hf6HtN
   sSKV5M+CFRi70t0aD3UyF0gt2Y5RoZe/oeo/CUTBBBp7xHljUa3UqRhXk
   M6R0t0t1/YA1nNiN3Ekh3xqizvCFS4dhESnNBtdUyzkZBB1TAgvj+K8Mi
   A==;
X-CSE-ConnectionGUID: 143Co4OURHGKACUsq56B5Q==
X-CSE-MsgGUID: IoGMF+HRRHK1/jAgK0XzIw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7649203"
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="7649203"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Jan 2027 01:21:08 -0800
X-CSE-ConnectionGUID: QdLWUk1qTnS4Mlc9zj4xKw==
X-CSE-MsgGUID: 3BZp2FiBRcaQ9hZF6wxKsA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="21242328"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 02 Jan 2027 01:21:07 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjvIP-000000001DP-0npB;
	Sat, 02 Jan 2027 09:21:05 +0000
Date: Sat, 02 Jan 2027 10:20:16 +0100
From: kernel test robot <lkp@intel.com>
To: Bart Van Assche <bvanassche@acm.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [bvanassche:thread-safety 556/612] Warning:
 fs/proc/task_mmu.c:1300 expecting prototype for smap_gather_stats_range().
 Prototype was for __smap_gather_stats_range() instead
Message-ID: <20270102101434.gQMGUSAf-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/bvanassche/linux thread-safety
head:   35e14830d90c56a0763055cff0ffd7b081c403ab
commit: 7de131e47766cb7efb7cd5848992c89566f46065 [556/612] proc: Replace __context_unsafe() with context annotations
config: m68k-randconfig-2200-20270102 (https://download.01.org/0day-ci/archive/20270102/20270102101434.gQMGUSAf-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 16.2.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270102/20270102101434.gQMGUSAf-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270102101434.gQMGUSAf-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: fs/proc/task_mmu.c:1300 expecting prototype for smap_gather_stats_range(). Prototype was for __smap_gather_stats_range() instead

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
