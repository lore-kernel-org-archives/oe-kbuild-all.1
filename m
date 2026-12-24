Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108983;
	b=S0vYljPzzdRhPqof+sBHZddfbSV3QloqtIM0t6ySzdj2VFKThuqCWWFpGrgRHaAypCAP
	 NDTrU0Hfii/JkTlrGBKmgHMbDjlYqucXhxC+NpT5Djj7xnDLq0RX2GYAE0c4cVfw+3bfz
	 ktXif/h7wEiymLFFsvHIsVgxM3aPh5lo7LSI1JoJNoYVV1mnrfdHkpxSug6I4whxnmdFg
	 MOJPJeujnt2fLDPGzPPcSC4qENy9yEbcpOrX4V7hRjpftC94d4jFHZj+/fIzxJJUA8WFD
	 YihM3JpiPzVndyWeZ5fqTvzC3EnCiNN2GnlvdR081SrF03GuFHIIBUv2mU0oNETBwBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108983;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=5fcC4Vq3dQqCo+2owfk2bmR2aCH8/a+6Qoq33HsHYFo=;
	b=Y8F1e3Pju1eYtuJx2vKUA0V26q+r5hAbq7FCZV1ZUyYlL2QfE7xmzzK4h/E1tcluMtY7
	 b+H/nEBjf6J9jaJoCkT1w29HdbEnkbtxH+igetmVJoXs4dOpOFCJbGzCLZz+4PSSyHlRk
	 HbFqTU57dTa1LdbczRcbPxX2cEx8DvACfvdji1h717yah38N9jpAB0RJseQ6mOz03te6n
	 C9vYgx77Mo2QRN6dPMzOVaer79JWnBmUPX9dNny+pIFj/Ga5/tMHmJH5Zne7JiNO5oJN8
	 dJIsYHwr20J94Zi1G+CXNDpPa2zNMWNPONSmqWhzMUkEC8DAzWCKDMxFYCNzNFWD14w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JYrL6qE7;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3187606A33A
	for <oe-kbuild-all@lists.linux.dev>; Thu, 24 Dec 2026 10:43:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3187606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JYrL6qE7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798108981; x=1829644981;
  h=date:from:to:cc:subject:message-id;
  bh=5fcC4Vq3dQqCo+2owfk2bmR2aCH8/a+6Qoq33HsHYFo=;
  b=JYrL6qE7woG8zbHZq6TEdZBFk73TB0oBYCzRryVeNdyTV0SH8Ruynf7v
   IavlLLsRzkH5IiwpyvSZ7deoiS4kBkzWkh/3gmZIxuVMGKAJjJEu2c5pP
   UODsNiFdWpqtC3syNODBS2Fp5a5lMtEYIdnIRo+kLyny5KzZct3u9kKcN
   tG2Oub1g8kOAO6qE/3jO0+pfJAF3Wltm7pSROoARt0hkT+sRGDM3QhjMj
   O276gZXQ6Lv3sVsLrYAheRlXdd2p+2l7JPdOa4sEpWali95B8FPLatmti
   vSUHMjCOrzcyTVs97BwPuaJXjDVbTqh2d+gSamJKeWW+LlpovabnSBl50
   Q==;
X-CSE-ConnectionGUID: pKT7XVA8Sy+s/DszBtWCqA==
X-CSE-MsgGUID: H2fg/QGkQl2shqj5iTTXTg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7084233"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7084233"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 02:43:01 -0800
X-CSE-ConnectionGUID: w6mDMIpgRz20BvzOn6L9/w==
X-CSE-MsgGUID: FO2uN83YQnivZ9LZKvn06w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="11095624"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 24 Dec 2026 02:43:00 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xggHh-000000001nZ-0OUa;
	Thu, 24 Dec 2026 10:42:57 +0000
Date: Thu, 24 Dec 2026 11:42:53 +0100
From: kernel test robot <lkp@intel.com>
To: Karl Mehltretter <kmehltretter@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Peter Zijlstra <peterz@infradead.org>,
 Hongyan Xia <hongyan.xia@transsion.com>
Subject: hppa-linux-ld: fs/xfs/xfs_trace.o(.text+0x46ae8): cannot
 handle R_PARISC_PCREL17F for preempt_count_add_notrace
Message-ID: <20261224113926.wS3zJ46M-lkp@intel.com>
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
head:   19ccdec18fd37b0d8444f1eccf231f2e344450a2
commit: 3100839ff10eb9e50296c110c284930650ddd951 sched/preempt: Check preempt counts in notrace helpers
date:   2 weeks ago
config: parisc-randconfig-2002-20261224 (https://download.01.org/0day-ci/archive/20261224/20261224113926.wS3zJ46M-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224113926.wS3zJ46M-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 3100839ff10e ("sched/preempt: Check preempt counts in notrace helpers")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261224113926.wS3zJ46M-lkp@intel.com/

All errors (new ones prefixed by >>):

>> hppa-linux-ld: fs/xfs/xfs_trace.o(.text+0x46ae8): cannot reach 000048c5_preempt_count_add_notrace+0, recompile with -ffunction-sections
>> hppa-linux-ld: fs/xfs/xfs_trace.o(.text+0x46ae8): cannot handle R_PARISC_PCREL17F for preempt_count_add_notrace
   hppa-linux-ld: final link failed: bad value

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
