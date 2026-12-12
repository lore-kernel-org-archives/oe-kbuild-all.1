Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797109085;
	b=eZP7ppvl0PBeBQTOUngby/9wG50WtlPz89OwHDG1UUeij9A5lc322fXkfdhTAULwZDZi
	 CZ7R26tCrPwSph4hbqCdfNZriQRvL/gFr7yFTrk3rAIO+UB31QBk30vLILJa9XdQQhSw8
	 1+V0CTPZDaL6JGt2BubGoCH5h3+rWPfvfrfQXDQWvu7sCsoVV284MTIDnm+vZ0QwWo1HB
	 NHgont+mhENs1rOko8l5y9/lBwuBHhIjE5/oTBNAFWbsM4jdq6OBvrevqolprZCBCVhwq
	 wvSztVRpDZW301azqJ/BaK7tqb+XxUEarA7ajTrboqYizsfzJAgztlLRGgDByoV2bzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797109085;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=syTWogLr6iMj+RAs/p6P4E+r1DS4A0ePJdZBrV2I0OA=;
	b=wRQHlQ6q1YhylvHVQEtdB20C4Si/E43qJuTdeYi2J6PE2oOQmnQufLXAL7vafjSLQBPf
	 oh+4UjR1QWVBlodle+63M8bUvi0aBKXmNK7jbzIhS2B9QAjXGVITU35B+TYtzIMzw+wbN
	 WJRQSAgvJsEEkWrMIfF0/44iW2Grl77gwgArZcGKlqiO95SSxPjLBmP9c6R1e6CvtG9rT
	 9Af/GCZMds0lthaSIWK63LeYzv17nf/1ZDHCeif2LYi2Z0wR3lZjLWuuwncHrbm++KzwX
	 3HDEYu5mSCOSZZo5yeI+Q0VQVATabZgC2k7gh84ZQmk9dTucYl9T4RMrcZtattryAig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TJJgiUi3;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE695606A31D
	for <oe-kbuild-all@lists.linux.dev>; Sat, 12 Dec 2026 20:58:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE695606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TJJgiUi3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797109085; x=1828645085;
  h=date:from:to:cc:subject:message-id;
  bh=syTWogLr6iMj+RAs/p6P4E+r1DS4A0ePJdZBrV2I0OA=;
  b=TJJgiUi3Jt0PFCjKDwCZZYrTbeyV+Fag+CKmjzSGHD9IihA2eFINstfc
   CJnWonE8fTiHf2t857J0gsJG48rbM5hbISCyRz5s1MKyq5Hqg7X9T8X0F
   yY8W47wpfBouCMeZke8pcz1CTGcG0ikwBQYdugCJy7ytlwJ+mSu0LO8Rw
   uvqyTsCd6j8paR/2EY3lK91CRsx8o8EXLFbKuq0xkOhL6r/GbiRjv/tvR
   AFXpYsKweM19IKjpg6HV1cEn/5vLHxtXF/zaqshRpky+epcDTCjW/6vg7
   uMwCpFcU0FrSHwsOr6J7BMicfK30ksyAb8hJWuy4uCLgv6iwCm85xZRma
   Q==;
X-CSE-ConnectionGUID: 6aPxteC2TiisHhAZSjyHGA==
X-CSE-MsgGUID: iO+eeKrTT0id8K5zP3wcvg==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6169887"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6169887"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 12:58:04 -0800
X-CSE-ConnectionGUID: YW52eM07Rc2Gnutshdf3Zg==
X-CSE-MsgGUID: IMvHF8S5SwWmfS8gLRAkOw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="16093723"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 12 Dec 2026 12:58:03 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcUAK-000000002EV-2SlM;
	Sat, 12 Dec 2026 20:58:00 +0000
Date: Sat, 12 Dec 2026 21:57:46 +0100
From: kernel test robot <lkp@intel.com>
To: Chao Yu <chao@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Jaegeuk Kim <jaegeuk@kernel.org>, Zhiguo Niu <zhiguo.niu@unisoc.com>
Subject: fs/f2fs/cache.c:147:5-24: WARNING: atomic_dec_and_test
 variation before object free at line 148.
Message-ID: <20261212215246.InZo46N3-lkp@intel.com>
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
head:   368c8aaaef5e76664339c54d364cd65e0a1970b0
commit: 4e80250bcfbc689efc6fd4d1b4e9d581ac3a7ea1 f2fs: cache: implement metadata cache
date:   3 months ago
config: hexagon-randconfig-r2109-20261212 (https://download.01.org/0day-ci/archive/20261212/20261212215246.InZo46N3-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 46df0d77dc500b16a9688600632595f2523acea4)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 4e80250bcfbc ("f2fs: cache: implement metadata cache")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261212215246.InZo46N3-lkp@intel.com/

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
