Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798361930;
	b=Jh7Z5pKPZQyx4fdnH6KQUqRXDvbsSuOhZXBXuQm0fsB47cwtBuyQItayP658q8WCaZ9M
	 SMf9IU4b8qdmASZgrqryYtWIwo4gizoqHgPCs5SCUR22p200gc5otekouA2H3nuvZd0rG
	 ojqz+ICi6ofw21VtXNmj+IhzsBn7Q1RMCaxkO/k4DhE+gktQAdd13nvf9Ry9cYEEpXW/T
	 QMSkU29LKZqg2BO7jsTGGMzQEMNjHdX/pZrtydCGRRG11ouKkdgO8iFmcIWRhasfoyfoj
	 lFnRjpb5AZa6xFevGofpczqIwKwoaq3gaOADknzWv3Ggk/IcJN3b/Q0fAkQkMyIuBzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798361930;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=OIqngHzAAWklyoyexCIAGNpMszbGl6ZYCbaacxtpWPQ=;
	b=fHvIthmebpb05//F5o6nQsNw9b6HFYko+u5df1Qzl0XvJDrSTornL7Qo1rSWjKN8i0Om
	 d2k9YHk66+mKCmxyELUdnEGKm4WhkCMcB6R0YVETygjIGVVakpzWLX2paAQRV2BB9Is+1
	 y+TaKRBxfU5438S7urUXutb8Ia+LZc8acl/h0ZhVmqWGql5Y3q1PigmHurVrRookL8cgB
	 B0LNsQ5cJnSxikD2GOLHQKHeEsTr5NrzAcYzHCPr5PKr9CmXaaOel4xLa2GUxR1L6ba0W
	 SZoh9XNAyAQ/hjN4x7LqTCOMgvBXPcpC57PBNwMX6ScEz9vehqeFv1rsF7mZDguAxzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LBmnm9MN;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC0A2606A320
	for <oe-kbuild-all@lists.linux.dev>; Sun, 27 Dec 2026 08:58:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC0A2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LBmnm9MN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798361929; x=1829897929;
  h=date:from:to:cc:subject:message-id;
  bh=OIqngHzAAWklyoyexCIAGNpMszbGl6ZYCbaacxtpWPQ=;
  b=LBmnm9MNwXLxf7fQklFUUBeNN68tPurHKy8RDCogK8fwFs7mcWeSm81Q
   A7qWi5iFCJUOQvHC1iC/4MMDn7yvZNjoH1vc+Ok/0NSEW7VSPIy/yfHv5
   D/o8UyEPUaNv5PfVis5YbealtkkzCC0CuWus+pF4YzbCd7fGMjaL9VlWk
   7VF0jzCxCowy8ReC26cZBPlCGmnLRtk7T6mgQdNFZw2ew2UwMk6Qzy9nl
   69j4qHzMsr5vTgs3ijIEPnqhUy0zKdJpKFO79M9hKHrDRHm2ndQKXoxOo
   RERoK7pfssKZPUTMFhIcDU4r1CKFrFlRx2oTHbtarcvjzJsasp39KA6ES
   Q==;
X-CSE-ConnectionGUID: KVvesUWDSCuS5MRZ6wleGQ==
X-CSE-MsgGUID: dsZCICrWQsavB0h38l5wmw==
X-IronPort-AV: E=McAfee;i="6800,10657,12007"; a="7253831"
X-IronPort-AV: E=Sophos;i="6.29,129,1794902400"; 
   d="scan'208";a="7253831"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 27 Dec 2026 00:58:48 -0800
X-CSE-ConnectionGUID: Av8C0bXmSfOSiVZHuF2tvA==
X-CSE-MsgGUID: ARsF5TaZRoywr2GOK/gtsw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,129,1794902400"; 
   d="scan'208";a="17819008"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 27 Dec 2026 00:58:47 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhk5U-000000003Jl-3V7p;
	Sun, 27 Dec 2026 08:58:44 +0000
Date: Sun, 27 Dec 2026 09:58:31 +0100
From: kernel test robot <lkp@intel.com>
To: SJ Park <sj@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [sj:damon-hack 228/241] mm/damon/core.c:51 damon_rand()
 warn: always true condition '(span <= (~0)) => (0-u32max <= u32max)'
Message-ID: <20261227095235.I1TMYylU-lkp@intel.com>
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
head:   3d77c109a9a184c4e0a94c8407243eccf2a391e0
commit: b8b36dd6276488dd526bc28ff998e32fb2eebd58 [228/241] mm/damon: set damon_rand() not static inline
config: csky-randconfig-2200-20261227 (https://download.01.org/0day-ci/archive/20261227/20261227095235.I1TMYylU-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 13.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261227095235.I1TMYylU-lkp@intel.com/

smatch warnings:
mm/damon/core.c:51 damon_rand() warn: always true condition '(span <= (~0)) => (0-u32max <= u32max)'

vim +51 mm/damon/core.c

    43	
    44	/* Get a random number in [@l, @r) using @ctx's lockless PRNG. */
    45	unsigned long damon_rand(struct damon_ctx *ctx,
    46			unsigned long l, unsigned long r)
    47	{
    48		unsigned long span = r - l;
    49		u64 rnd;
    50	
  > 51		if (span <= U32_MAX) {
    52			rnd = prandom_u32_state(&ctx->rnd_state);
    53			return l + (unsigned long)((rnd * span) >> 32);
    54		}
    55		rnd = ((u64)prandom_u32_state(&ctx->rnd_state) << 32) |
    56		      prandom_u32_state(&ctx->rnd_state);
    57		return l + mul_u64_u64_shr(rnd, span, 64);
    58	}
    59	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
