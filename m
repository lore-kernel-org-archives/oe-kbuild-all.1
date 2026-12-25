Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798185949;
	b=Mp+rM4TocDWd8oK9EY0kvYAa+zBllEPVa+l9nitjmpCFJkMMWvL5NliPoDvXX1fWZ6Hv
	 xkxQKNN34JF2xh9ll/6TkYyP+zJIZdh7DfGTS2mgPJrV7BnyEnqaSUWdM7HGfzAa5b0V4
	 7Vjr2MXLD2BB8Kmlt/rieGFwr8LWdrZpErFvp4Y6HKB9yx/Sf2ai6ZGNmhPrA/LV/93mo
	 uv9l11Q+WqL45P/whewACTEwfugLzOaC12MlVyP1H+5INZQeWszMRQrucKUBGo9vPCFVN
	 mXmZmKBV9LoUiah02W7QYbl+R3Xu+/QWlb9Q/RNQgfLooA1ZLqEW3CV9Ojpa53BP/MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798185949;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=i+VvaDiFsBXI0sH8YGGBBPM+PtYkraoZxiESai+hgYU=;
	b=nwyCfGD5d85sOiGX0xQ88+a93L6cmNnDMLEaf5+SkTaUp7B6uY5LDBwPqMbNQOcix8y1
	 JLnXkUzfOalUmdTEiC8rHnuHX3TQhg5l7s57qqV0vy9TcNQSDfn6wZhrRVqHVb3aLyc91
	 FQ2FYmRC5ENI2oEnaZoV7GGujgpsKpYbwIPfn8QwlIx33zw4nDF9Updp3l0emqW2B7ecI
	 lbUFryVVp7qjx7usVoUCvVrqfcln2N9MH7QTPg0ib2BSNoOl2cXrbQZalzN9DPklJMRiY
	 0kL6N4/31Y4gtqajFAi+cgVW+MnwX5gXOAKVsdmAqpn65cazMYPDw5OUuXMreLD7wlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QbiFVscz;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C470F606A31A
	for <oe-kbuild-all@lists.linux.dev>; Fri, 25 Dec 2026 08:05:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C470F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QbiFVscz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798185949; x=1829721949;
  h=date:from:to:cc:subject:message-id;
  bh=i+VvaDiFsBXI0sH8YGGBBPM+PtYkraoZxiESai+hgYU=;
  b=QbiFVsczkb2XV9Yf4l6Mm1SWa//OvY4CCvFjByx/93sZhsdF/ccGHoQP
   nLXBDkCBlhm5rP7Qy+yDTkqntgyFMWvOcedHcGYZ1b/2kp+x8Ozxv4k0D
   zVYpA85sGKlOUxYkvQfS4M/e1dEpyrATao9Hqby2bi62/AWJJb30gCGfA
   b0lzDkmiB3687luyjq2Zor+Z79Ve5dsVYP6BJ69vmz+7aABBD1Jy4Z+Tl
   NgBxdktDgvS7v37V/aA2kjhmc8hKXOWzEYdqxyk/pZ2+WhTq+U0H4YldR
   BEyxtIrTCk7NXsX6EgdY5oCVGE/KpYZEjixSOMbyri4TxqK1HrdCtm/wH
   w==;
X-CSE-ConnectionGUID: UzzmWCE7Teenpk3luyPIVw==
X-CSE-MsgGUID: BhlHiojJSVWdY7RpMSMw2A==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7243632"
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="7243632"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 00:05:39 -0800
X-CSE-ConnectionGUID: 6rfzq8s8RymjJmo0pevqTQ==
X-CSE-MsgGUID: pohHfaZDQ4e6h7xH3ROiNw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="11271757"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 25 Dec 2026 00:05:37 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xh0Ix-000000002Gt-1HXX;
	Fri, 25 Dec 2026 08:05:35 +0000
Date: Fri, 25 Dec 2026 09:04:48 +0100
From: kernel test robot <lkp@intel.com>
To: SJ Park <sj@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [sj:damon-hack 204/214] Warning: mm/damon/core.c:1303
 expecting prototype for damon_ctx_addr_unit(). Prototype was for
 damon_ctx_min_region_sz() instead
Message-ID: <20261225090034.IUgEgCuP-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/sj/linux.git damon-hack
head:   4308d78201bb47e0ee68895093e1e6400b4e7344
commit: f49b3b563cebd66884eb485c7e8b26cdd46b9e00 [204/214] mm/damon/api: add addr_unit and min_region_sz set/read helpers
config: sh-randconfig-2003-20261225 (https://download.01.org/0day-ci/archive/20261225/20261225090034.IUgEgCuP-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 11.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225090034.IUgEgCuP-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261225090034.IUgEgCuP-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: mm/damon/core.c:1303 expecting prototype for damon_ctx_addr_unit(). Prototype was for damon_ctx_min_region_sz() instead

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
