Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797491211;
	b=iuhr0Ld8xoXhucdr9bPpyAaLCCBbwcBSFEMWMfyENJOt4f8hbwVqAp7l74uHmd8Z3by/
	 amsBIuAXQblmshTOUg4ijwZePHLXG6pTdiiJXZz2R88zxBqf8zr8IiRh53wH5LVikuv5x
	 pzmu/N9zU73qUrQT2iptUzHt8WiaQI2Ex6keE61LMoeXUjaAShOoOxpa5Gl0SFnor5Dzv
	 Znz1LaklMFmsqLVTMkOOrTUXoUqSJDUhvbEApZTkFWxUmK5ietr+DioJ3yrvV0vuUakFg
	 62CuIqQP1Z8hZdsKMp8FJRdRhXCMgcZuyTObJgDXOaFNKvmtExeLTkOM+vZXOlWLOeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797491211;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=8cGWPyTLSSe7q0pguZJjNS/97ix3aooKcks6WLv3PAQ=;
	b=fcfZZuZqqqMaeRvAIr3a8NOkaxX7bx7XYcWTf0ww5DY6d/BxohJREEwGcaWkNYeQp8yV
	 44AksMJ6HAn7X8voVzl+M6OsY4muFSKHDuC5fkI7mjSRxK6tHMbjD+5toX1nuwlJEl8Xk
	 30gWGFGmZ7/IAW0kHU+l+iEGHwGGXr3xDVQuW1gV/L3llK5z4mPq5RK76lw7hgt/GTkT8
	 SCaXcc2aQWYYedDNv4VlmzJX6X5k+dHeMG2zsxv3G4CdOdCfG2W54I+mgDJqqBaKP9AUD
	 AfnQT2y+VDgB5V+IA+2zA1t1aOVODzsXqcUWKvyovyRf++P6qE8vj2l67ds7Cup77Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J+vBDjaT;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B31AF606A31D
	for <oe-kbuild-all@lists.linux.dev>; Thu, 17 Dec 2026 07:06:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B31AF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J+vBDjaT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797491211; x=1829027211;
  h=date:from:to:cc:subject:message-id;
  bh=8cGWPyTLSSe7q0pguZJjNS/97ix3aooKcks6WLv3PAQ=;
  b=J+vBDjaTprQJ4KRCi+VdLxtCNVbIOt2NxMJtH9KQqzobFeUDAjA4TQkq
   ZB6ecfNIYb7adqjv+L43WGVBVdwWUecFW6bGVdxbI52LSwRwRMCW8UVrj
   5ANf/KMrC0AR94ggI+LH4VEHNoMdu9V84TYp5feRTpV4rDtYkCkj9vO4h
   n0jL9ut9h7SeH5dL0Ld5vM+xqsyLmHCgwPGPuFNwH+5UyVkLYii7i0zJR
   MvzwL4TDft0geJYodvbefsoDM7Q+XBY4sGyza5T2LlqKEP4WM2Nh5wOAv
   OeMq6osmJywFBUaTIExn3yh1/A576cD8xB71IAfh1zZzpWQ4pYO95eRmw
   g==;
X-CSE-ConnectionGUID: dod/9NksRH6tt9/5GGqCbg==
X-CSE-MsgGUID: MreY8rv/Qe+JBkzQOvUeSQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6481024"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6481024"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 23:06:50 -0800
X-CSE-ConnectionGUID: bGBEhY8fT3i8Ptri6SxpWQ==
X-CSE-MsgGUID: +D3BoLDVTEWk8tVd/v0VfA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17833913"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 16 Dec 2026 23:06:50 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xe5Zf-0000000044j-01M4;
	Thu, 17 Dec 2026 07:06:47 +0000
Date: Thu, 17 Dec 2026 08:06:42 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android17-6.18 0/11]
 include/trace/hooks/madvise.h:10:1: sparse: sparse: incorrect type in
 assignment (different address spaces)
Message-ID: <20261217080310.kYb1aro2-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android17-6.18
head:   50bfd40267b36426620a107a6ba52d4c80034fb0
commit: d4aae9f4e8bb4b2d722bd1339ef0f205544a3313 [0/11] ANDROID: madvise: add vendor hook to bypass process madvise
config: i386-randconfig-2302-20261217 (https://download.01.org/0day-ci/archive/20261217/20261217080310.kYb1aro2-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261217/20261217080310.kYb1aro2-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261217080310.kYb1aro2-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   mm/madvise.c:571:9: sparse: sparse: context imbalance in 'madvise_cold_or_pageout_pte_range' - different lock contexts for basic block
   mm/madvise.c:791:9: sparse: sparse: context imbalance in 'madvise_free_pte_range' - different lock contexts for basic block
   mm/madvise.c: note: in included file:
>> include/trace/hooks/madvise.h:10:1: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected struct tracepoint_func *it_func_ptr @@     got struct tracepoint_func [noderef] __rcu *funcs @@
   include/trace/hooks/madvise.h:10:1: sparse:     expected struct tracepoint_func *it_func_ptr
   include/trace/hooks/madvise.h:10:1: sparse:     got struct tracepoint_func [noderef] __rcu *funcs

vim +10 include/trace/hooks/madvise.h

     9	
  > 10	DECLARE_RESTRICTED_HOOK(android_rvh_process_madvise_bypass,
    11		TP_PROTO(int pidfd, const struct iovec __user *vec, size_t vlen,
    12			int behavior, unsigned int flags, ssize_t *ret, bool *bypass),
    13		TP_ARGS(pidfd, vec, vlen, behavior, flags, ret, bypass), 1);
    14	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
