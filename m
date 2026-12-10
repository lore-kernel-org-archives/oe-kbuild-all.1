Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915911;
	b=VVrcq8ejDAkiABJ69Ry4AAxMWJgRf2uf9WTNeyt/Z9S99PJFul6GHtesT0/D59VDpnU2
	 TWoWnfrazDoNMibPMOXtMrGDOZ4AjTI870hpBoWe7ULAH9FSg7dKmofa5jwwAhBxA3PPr
	 fEMHKBt4uEKaCgN7caaA2dA4Hk0V2Mp5OA9d3bbBi3YX/vLoRJptHLwmTyLr+5v/QVbgP
	 fzMzKBVfQLqj561GF0JYjlpC+P336RfJZFn9fd5KIjhPFwypi3drypRxlkP0x3yRhVqgq
	 tNnRTm8ZgsdI5w6kDDnRIZQxvTyiNXQsylAoticc1LWs7+2HylucgdKOySFDjmcoMMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915911;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=qFH5CCedDKeDO1ctOcP4IjSVsV6P8Erq+PdF/MSJSko=;
	b=A0/cTcmquT2aUUFRy3JzQe7wgtjSpo6L+nPz0iBE5p4pybgtMmxlvN+kgYt9Ca4tg1ll
	 sXddXqLEY718BJUV5ZVJHBUQiphJImOYD3KesWExDTlpmWtzTwMeMRA9fX5L2G8LJM5cF
	 G+sJDHtXGx3ZAaWbpkEYVYC6PE2pOL4t8+94oIm3tey5y60BZH8AePOPT1OjS+dvIHt4i
	 7zxogqQ5frYQs+/u1679hjUZD2VtQWhJIak8n1ZiW/DVuoOksvzatXk1Ob3zEV/3OOYOQ
	 gpkAp62hLRN/3M60KmWTld/5sFGRvkNO+7RuJ3k+DT9YYfcnUwvQgH5gbBD9lvIUd+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LPb0VemB;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB108606A327
	for <oe-kbuild-all@lists.linux.dev>; Thu, 10 Dec 2026 15:18:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB108606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LPb0VemB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796915910; x=1828451910;
  h=date:from:to:cc:subject:message-id;
  bh=CEoPwVOVbyMfq7w0GAjUv6tWVCnQ4TKoxycmNjay+ao=;
  b=LPb0VemBYgC8SWK8xBSNimACWhXHqZfxLozShZJSyQQlyQxvnpRBBMf5
   QBBkCz24jjNPk+unZPMF0+xKIYOZF7abW5x+CH+7MsNPXDVmPaurULHJO
   bXq2Mo8oibGA7LwZiQH8GNzTnNcD0B+So2wUFerYm9vXAOmBX45KTEYF3
   bP70Bd+HWev0C7rUofsEEhPap/yIuigbx7KuUch+ucK+iwGM7a/sKBCmV
   z3SjtTBlHll8ADAiJvVKpZtXDK0kVe3372lfzYdwwAS3/SbNhWVTj2tnI
   n+y+xSodk/INDhFcHUCjqrdyxNB+6dA6ECtu5tjHCpyA9iVmFEQc012zp
   Q==;
X-CSE-ConnectionGUID: i8TxxAsoQFC65Dv4YKAqUQ==
X-CSE-MsgGUID: avteSO2ZSIOkOurpHuG2VA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="378788"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="378788"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:18:30 -0800
X-CSE-ConnectionGUID: TTRDrI8KRbm8jju3ZjbHsQ==
X-CSE-MsgGUID: m+c8ZFUSR4+X3xGTvRoJSg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15397834"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 10 Dec 2026 07:18:27 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbfub-000000001Z9-3Jb8;
	Thu, 10 Dec 2026 15:18:25 +0000
Date: Thu, 10 Dec 2026 16:18:19 +0100
From: kernel test robot <lkp@intel.com>
To: Mark Brown <broonie@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [broonie-sound:for-next 2/2]
 init/main.c:808:(.init.text+0x88): relocation truncated to fit:
 R_ARC_S25W_PCREL against symbol `__st_r13_to_r15' defined in .text section in
 ../lib/gcc/arc-linux/12.5.0/arc700/libgcc.a(_millicodethunk_st.o)
Message-ID: <20261210161419.dHxgrdlG-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-next
head:   deac1c2b94af4c8f0487a52eb107d01410195c66
commit: 7cd3ebc8adb0183986725d8ac04dc2694eb2cc57 [2/2] Merge asoc/for-7.5 into asoc-next
config: arc-randconfig-2003-20261210 (https://download.01.org/0day-ci/archive/20261210/20261210161419.dHxgrdlG-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 12.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261210/20261210161419.dHxgrdlG-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261210161419.dHxgrdlG-lkp@intel.com/

All errors (new ones prefixed by >>):

   init/main.o: in function `do_early_param':
>> init/main.c:808:(.init.text+0x88): relocation truncated to fit: R_ARC_S25W_PCREL against symbol `__st_r13_to_r15' defined in .text section in ../lib/gcc/arc-linux/12.5.0/arc700/libgcc.a(_millicodethunk_st.o)
   arc-linux-ld: final link failed


vim +808 init/main.c

^1da177e4c3f41 Linus Torvalds    2005-04-16  804  
^1da177e4c3f41 Linus Torvalds    2005-04-16  805  /* Check for early params. */
ecc8617053e0a9 Luis R. Rodriguez 2015-03-30  806  static int __init do_early_param(char *param, char *val,
ecc8617053e0a9 Luis R. Rodriguez 2015-03-30  807  				 const char *unused, void *arg)
^1da177e4c3f41 Linus Torvalds    2005-04-16 @808  {
914dcaa84c53f2 Rusty Russell     2010-08-11  809  	const struct obs_kernel_param *p;
^1da177e4c3f41 Linus Torvalds    2005-04-16  810  
^1da177e4c3f41 Linus Torvalds    2005-04-16  811  	for (p = __setup_start; p < __setup_end; p++) {
17b655759e83fd Raul E Rangel     2024-09-11  812  		if (p->early && parameq(param, p->str)) {
^1da177e4c3f41 Linus Torvalds    2005-04-16  813  			if (p->setup_func(val) != 0)
ea676e846a8171 Andrew Morton     2013-04-29  814  				pr_warn("Malformed early option '%s'\n", param);
^1da177e4c3f41 Linus Torvalds    2005-04-16  815  		}
^1da177e4c3f41 Linus Torvalds    2005-04-16  816  	}
^1da177e4c3f41 Linus Torvalds    2005-04-16  817  	/* We accept everything at this stage. */
^1da177e4c3f41 Linus Torvalds    2005-04-16  818  	return 0;
^1da177e4c3f41 Linus Torvalds    2005-04-16  819  }
^1da177e4c3f41 Linus Torvalds    2005-04-16  820  

:::::: The code at line 808 was first introduced by commit
:::::: 1da177e4c3f41524e886b7f1b8a0c1fc7321cac2 Linux-2.6.12-rc2

:::::: TO: Linus Torvalds <torvalds@ppc970.osdl.org>
:::::: CC: Linus Torvalds <torvalds@ppc970.osdl.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
