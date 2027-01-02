Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798890493;
	b=IlFZwn0DQ/dYvXGSoXYWDVjnSqf4CtSl1fYHTlNEM53kAvCsTqGdU1Fmb7xkgJxCWFWl
	 MFBIgOYzWG/ViSrVyBVDRa+1yw7yS17DuW0YUwv7mNrVDQqw5akpt0UCKkpL5mG4Kv+4U
	 B3TsiEBvmKm0JMOR2jhskC14XdIpbu5wx+6urX+S4PBlgNdlGpcU++2VI+0uZ+h3TYhMO
	 pDjvag9QpDHYln38HvZKWHLCHcTek5/KcDRhAo+qzam25ZgAwRlGTCZPZJFGZK8+kWIOr
	 CFSc821rK5+BgyX03gBFgtRItgirYWDx/wrF6TjawAQn5EcmhKOWfTVwayL7mSoKJFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798890493;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=zS2WbanSxlVh578q5NUeeoPFTKmfoIuf5RMrtie+3pQ=;
	b=UnQGdFENSQAlttDIfucrbjPNGn9ezYdMp+pDsmwqxpstcrov7MAS+b4ng+/s5Itct53V
	 BOmxgW6YJ5pLOORj309+2pqXL5j3yo5qV4BfTgmk45nVP6LzPpnT9HhMMCq8QbkuArcWV
	 pSAFK8FX4IY00vIan5KfVnf0V0zW8bJmFbHBJERElXL8cLo1S1w39d/IaxJxn9MlAqn/c
	 g2vmCcbIztv1LM+731slfjyTVPXHJVaVyvn9UkxtFUxuFbDzydf6ZL2jSRG6MNs9CLhxC
	 V+h/kZTGcnkJOmRLV9QSgTnXK39pyAWfohwWhh4Zhu8xdCmrvg7UkWJ09ZlLfbLY3oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UaoFIufS;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CD7D606A31F
	for <oe-kbuild-all@lists.linux.dev>; Sat,  2 Jan 2027 11:48:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CD7D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UaoFIufS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798890492; x=1830426492;
  h=date:from:to:cc:subject:message-id;
  bh=J+ihzzJZN/RMN5EgyCSs+hiNNCjx8G6WYCnG/Tjej/w=;
  b=UaoFIufSDrLnCLx7unGM50/iANH5HEAdg8gaed7akypEFUtwMcBjX067
   gyWz+X1HsXXu68b7VkmQre9ytI77CI+xPR052Djyej7DsFeINJi/4abdg
   Ouk4XGlTzLL3wL55bmvrLVVbsAzqjFAdsn41hpj3YMzIynz4K/EETYB3P
   eyFkWvXN5Q7q9GLMjvGFgXYT8x8FFTodD32PKfe3J9BLYfCUVSgIZrFHn
   xxyY7tysRD+j/N/z4rgDh1Q5EqmgaC0CwcNZLiKpFBa5sJwsRApcQ8CGS
   sbX053P6o26vqLz0n5/Fbd/e/lkS8RFpkAj4wK5jETyJ6F1ybFxK4q74f
   g==;
X-CSE-ConnectionGUID: 2ejYDsXVRm+LmnXvdAoXYQ==
X-CSE-MsgGUID: i3b6iMHtSFmrjD493yuSLg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="2453423"
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="2453423"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Jan 2027 03:48:11 -0800
X-CSE-ConnectionGUID: Oeb1NgX3SkuwRp/hXWWvxw==
X-CSE-MsgGUID: trMkEfH6R8K+iRenfIt6cA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="21257782"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 02 Jan 2027 03:48:10 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjxah-000000001G7-2TDs;
	Sat, 02 Jan 2027 11:48:07 +0000
Date: Sat, 02 Jan 2027 12:47:36 +0100
From: kernel test robot <lkp@intel.com>
To: Marco Elver <elver@google.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Peter Zijlstra <peterz@infradead.org>
Subject: lib/test_context-analysis.c:192:1-20: test_mutex_assert()
 asserts &d->mtx is held but lacks __must_hold(&d->mtx) or
 __must_hold_shared(&d->mtx)
Message-ID: <20270102124103.3OVSnYoB-lkp@intel.com>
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
head:   4282ca8931bb8199f569bb2bb46752b22b6b31f4
commit: 370f0a345a70fe36d0185abf87c7ee8e70572e06 locking/mutex: Support Clang's context analysis
date:   12 months ago
config: s390-randconfig-r2101-20261230 (https://download.01.org/0day-ci/archive/20270102/20270102124103.3OVSnYoB-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 370f0a345a70 ("locking/mutex: Support Clang's context analysis")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270102124103.3OVSnYoB-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> lib/test_context-analysis.c:192:1-20: test_mutex_assert() asserts &d->mtx is held but lacks __must_hold(&d->mtx) or __must_hold_shared(&d->mtx)

vim +192 lib/test_context-analysis.c

   189	
   190	static void __used test_mutex_assert(struct test_mutex_data *d)
   191	{
 > 192		lockdep_assert_held(&d->mtx);
   193		d->counter++;
   194	}
   195	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
