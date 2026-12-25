Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798178548;
	b=N99LnjJt9LUiqPw1Dedg+xUqPBKhgEJ5ke7gdVcc2Jknk8M1nHqV98zvYfnYdXJS/g8V
	 vZFNX/TxqUGRCrMzdaaW/wJbVGzlH2+lo32WpN1LynxcSTF/NdBACpoPYYd2oY3Nqey3F
	 XBmLQFbxLRxXAQ+yhLnAGW2XkANaEwHNsAs6h240aOnU+Dqo7ajFachWx3oPxn4D1Bypm
	 MOwWbp3IQ/6VJSYh+fH/ZiArttC5eeSLC9LxaWP6BKWdBVmULJiBMmNTKSQBlKqTyYNjh
	 N9zRP8DwuWfI0dZNcqse8xVWWYrgsPE+nLP9QtDCybUNqiPlkmkvTee8uP5FUdKL74Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798178548;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=IPvdOmekhu7o1+cqxGE/xIDAEhyPU2j5S+41Xa3UEJI=;
	b=dgXDDHUDGDVfqeOOz+EWpXhUq01IJ4bJqTQ4XWUTDrgf9Xu0BKh4HKcrytj7Byc+ZgGK
	 kDhaqzXCbvRtLWnyOiKaTemd3fmjNhPBWmlfNqCSo32mz5qgFgqRmu9nelborwuKVzPal
	 L60zSCVuMvdOE8/iUmxvhOMrray2QqmLE8LquCtp2FUXE4xObHVDH34lFD1HzYEW715js
	 rvPEHR/oElMA3tey5vX2dejHJ8NFJvZQtZerQA1/PyYrHVGshxxiIqQPJIZNxQLp2QaO4
	 txRz4Zeej4CChc56xUMLRB8+xCm7L0P7ZmQWvJNZlOeEZ3uUFtAehSADtEJEytacEtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DFEscANP;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E3FE606A320
	for <oe-kbuild-all@lists.linux.dev>; Fri, 25 Dec 2026 06:02:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E3FE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DFEscANP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798178548; x=1829714548;
  h=date:from:to:cc:subject:message-id;
  bh=zXisL9JbU+HcvDmvn3W5jAZjFRTJa+dznKydCdIGziA=;
  b=DFEscANPi7VyTVomhZcGZzyczchujabnSSAvx8ANguerUQ4+cUUGL9Xy
   a2BTHKB/u80n9r2VuSiw9q/Mq4vtXRpYYWxiCAreIzcm7KH0ojjCR8Mzz
   ZGsOusohRMM36DyWpBQsj/gOsWx9x8D2YbsJj7qSELr+49guylOJT0cK8
   AAUCvUOeEKhRYzn+DY4G3X6pJRe9Xp76wkFJuO+C4RDXUXCeKRoJ6McXR
   qFqtZHw12dx/QDB9o1nuviSpdZ6NLx88hXh/oGaMG10cDsxI3N4m+9KP4
   C//Z4oZBxHptihftTispkVgZsckBTUxmEAO9Zv0u9azr6+SLLifbveatC
   A==;
X-CSE-ConnectionGUID: GqpSv4w8S1y7Ngiozoughw==
X-CSE-MsgGUID: 6GPlJ+YnSzCEJmkAwYLI4g==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="266901"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="266901"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 22:02:27 -0800
X-CSE-ConnectionGUID: 8RkuMWrGSqe901FyzNw88Q==
X-CSE-MsgGUID: 2mVW++1bQzqUW3JXZUaBMw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="19981620"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 24 Dec 2026 22:02:26 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgyNj-000000002Dg-1hIj;
	Fri, 25 Dec 2026 06:02:23 +0000
Date: Fri, 25 Dec 2026 07:01:51 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android15-6.6 0/2] fs/ocfs2/inode.c:239:15:
 sparse: sparse: restricted __le32 degrades to integer
Message-ID: <20261225065456.jgAVEWp8-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android15-6.6
head:   c0a5051a72853684b8d1badb447b68bed00a3f92
commit: f4cd214883d779ee8fd88399de1e748035f4a409 [0/2] ocfs2: correct l_next_free_rec in online check
config: i386-randconfig-2300-20261224 (https://download.01.org/0day-ci/archive/20261225/20261225065456.jgAVEWp8-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225065456.jgAVEWp8-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261225065456.jgAVEWp8-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> fs/ocfs2/inode.c:239:15: sparse: sparse: restricted __le32 degrades to integer
>> fs/ocfs2/inode.c:243:13: sparse: sparse: restricted __le16 degrades to integer
   fs/ocfs2/inode.c:245:15: sparse: sparse: restricted __le16 degrades to integer
   fs/ocfs2/inode.c:1284:9: sparse: sparse: context imbalance in 'ocfs2_drop_inode' - unexpected unlock
   fs/ocfs2/inode.c:1828:13: sparse: sparse: context imbalance in 'ocfs2_inode_cache_lock' - wrong count at exit
   fs/ocfs2/inode.c:1835:13: sparse: sparse: context imbalance in 'ocfs2_inode_cache_unlock' - unexpected unlock

vim +239 fs/ocfs2/inode.c

   235	
   236	static int ocfs2_dinode_has_extents(struct ocfs2_dinode *di)
   237	{
   238		/* inodes flagged with other stuff in id2 */
 > 239		if (di->i_flags & (OCFS2_SUPER_BLOCK_FL | OCFS2_LOCAL_ALLOC_FL |
   240				   OCFS2_CHAIN_FL | OCFS2_DEALLOC_FL))
   241			return 0;
   242		/* i_flags doesn't indicate when id2 is a fast symlink */
 > 243		if (S_ISLNK(di->i_mode) && di->i_size && di->i_clusters == 0)
   244			return 0;
   245		if (di->i_dyn_features & OCFS2_INLINE_DATA_FL)
   246			return 0;
   247	
   248		return 1;
   249	}
   250	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
