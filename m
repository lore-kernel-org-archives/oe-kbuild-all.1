Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797045340;
	b=JI3G71MevZaGQKj+dQRTujE4KasQ3/thOBX/ZpR9TwAyQitclzoaJWzq/Vgg/V/VaWnk
	 iISw3j7aIk2iqNGtprsodITHMvo7rWm+KdXUvk/79Jg2+UbonH4O3HZncwmrDTQmJVHrv
	 q2Mm03TUcBeF7rZ5uqe+uk2tnKVfxlRzqvxuAyghxUeko4e2W3X6zbNbLbQ7Kt8d5gW6z
	 WYW1KUKLpM3scG0auoYs9rvbz++svAdnGLdzDkperqQiu+F5/RHQLE+B5gADcR3RdkBIX
	 fVM8rvJKwTqrULcVmvvcSG9AxG0M16i25dUFPlCbHEXbfsftImOqyTFmgLmvdsTtZ5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797045340;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ApiL9ajBuGNwD3K0yzSXUSr7p7zmDqbLf9ouaJNLWPw=;
	b=lUZBy+g7naoCVSNGU2Mlt11LWYTtsyjLa0ARykzM6DvycriXJwyAIYqgdz0qnf7QMm2b
	 TbEGRWMFad6wo4hZRyFl8/OBOuw/Cy9l4NgQ3ZYlX1g64KghCN/x5lmrqo+rDzhzSnJ/L
	 xag2s0BqsDfitf9fPYBPYJsr57zVRzKdcx9AAlDn3+ZGNbFfT0nNj2Qud5OXNlhaDA50G
	 cdL6Smeem4SWg1qd53fjcSTpLaEzZ15TbFZG05WWpWaxALasMms/jikvi888qfhOes5Vz
	 AaaSuSc9pwIqutMfBurLsDgNxPUuZCI3Tu5/bnumqRB4hExN/XjzmWTlOQX4bp2va6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TeQpWEG+;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91BE5606A31A
	for <oe-kbuild-all@lists.linux.dev>; Sat, 12 Dec 2026 03:15:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91BE5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TeQpWEG+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797045340; x=1828581340;
  h=date:from:to:cc:subject:message-id;
  bh=ApiL9ajBuGNwD3K0yzSXUSr7p7zmDqbLf9ouaJNLWPw=;
  b=TeQpWEG+qwn9btq9yPnerSJH0FbEJD5Mm3UV8Wbpa8CP3XqpNIfAXsZj
   GLP4x2BoVOwi3Ugui0O6uX+fpJ+dA8GloT17WcHGT08y8IjTFMBPMdQLx
   rMieY5rKU2D/OX4y3t4rd0C+MRiHpu0cXDRabUaDGQRRb4EQ6FLUWnFdY
   Zy5oY1P2secyH2Yu7XETxlGvku5J0wR17pkGzxbnEWhvWB2BTuTuPDA+6
   MjukHBV2J570KFl6hAvDoQfdJHJUp4lIv74sz5k5dq9ckuOANOLUvd9Fp
   yu90Tv9pS21FcZJ+XHjokTQ5gogdVsApwIsNm02T8M+1gGNFB+zB/sMjb
   Q==;
X-CSE-ConnectionGUID: +i28s0AUS9SJGTKFl4q8bw==
X-CSE-MsgGUID: Yg1NykkHSe+f0BfpjoB/LA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6084230"
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="6084230"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 19:15:39 -0800
X-CSE-ConnectionGUID: UtWpyolNR5OF9cXfVl7HGQ==
X-CSE-MsgGUID: Ft7nqp1QTK68fEROsuTJ/w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="16036834"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 11 Dec 2026 19:15:37 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcDaB-0000000025v-0C5M;
	Sat, 12 Dec 2026 03:15:35 +0000
Date: Sat, 12 Dec 2026 04:14:54 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android12-kiwi-5.10 347/347]
 drivers/gpu/drm/msm/msm_submitqueue.c:114:17: sparse: sparse: unsigned value
 that used to be signed checked against zero?
Message-ID: <20261212041147.HT4mEmT0-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android12-kiwi-5.10
head:   6c31e0488862f4849a8a084e4212bce674599211
commit: 530278140b21c18bf53392ce59ee2f46b094286b [347/347] minmax.h: use BUILD_BUG_ON_MSG() for the lo < hi test in clamp()
config: arm64-randconfig-r2305-20261211 (https://download.01.org/0day-ci/archive/20261212/20261212041147.HT4mEmT0-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261212/20261212041147.HT4mEmT0-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261212041147.HT4mEmT0-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   drivers/gpu/drm/msm/msm_submitqueue.c: note: in included file (through include/linux/kernel.h, include/linux/list.h, include/linux/preempt.h, include/linux/spinlock.h, ...):
   ../lib/gcc/aarch64-linux/16.2.0/include/stdarg.h:48:8: sparse: sparse: undefined preprocessor identifier '__cplusplus'
   ../lib/gcc/aarch64-linux/16.2.0/include/stdarg.h:130:8: sparse: sparse: undefined preprocessor identifier '__cplusplus'
   drivers/gpu/drm/msm/msm_submitqueue.c: note: in included file (through drivers/gpu/drm/msm/msm_gpu.h):
   include/linux/adreno-smmu-priv.h:36:33: sparse: sparse: no newline at end of file
   drivers/gpu/drm/msm/msm_submitqueue.c: note: in included file (through include/linux/scatterlist.h, include/linux/iommu.h, include/linux/io-pgtable.h, include/linux/adreno-smmu-priv.h, ...):
   include/linux/mm.h:163:17: sparse: sparse: mixing declarations and code
   include/linux/mm.h:166:17: sparse: sparse: mixing declarations and code
   include/linux/mm.h:169:17: sparse: sparse: mixing declarations and code
   drivers/gpu/drm/msm/msm_submitqueue.c: note: in included file (through include/linux/sched/signal.h, include/linux/rcuwait.h, include/linux/percpu-rwsem.h, include/linux/fs.h, ...):
   include/linux/signal.h:155:1: sparse: sparse: mixing declarations and code
   include/linux/signal.h:155:1: sparse: sparse: mixing declarations and code
   include/linux/signal.h:158:1: sparse: sparse: mixing declarations and code
   include/linux/signal.h:158:1: sparse: sparse: mixing declarations and code
   include/linux/signal.h:161:1: sparse: sparse: mixing declarations and code
   include/linux/signal.h:161:1: sparse: sparse: mixing declarations and code
   include/linux/signal.h:185:1: sparse: sparse: mixing declarations and code
   include/linux/signal.h:185:1: sparse: sparse: mixing declarations and code
   include/linux/signal.h:197:17: sparse: sparse: mixing declarations and code
   include/linux/signal.h:210:17: sparse: sparse: mixing declarations and code
>> drivers/gpu/drm/msm/msm_submitqueue.c:114:17: sparse: sparse: unsigned value that used to be signed checked against zero?
   drivers/gpu/drm/msm/msm_submitqueue.c:114:17: sparse: signed value source

vim +114 drivers/gpu/drm/msm/msm_submitqueue.c

f7de15450e906ed Jordan Crouse 2017-10-20  100  
f97decac5f4c2d8 Jordan Crouse 2017-10-20  101  int msm_submitqueue_init(struct drm_device *drm, struct msm_file_private *ctx)
f7de15450e906ed Jordan Crouse 2017-10-20  102  {
f97decac5f4c2d8 Jordan Crouse 2017-10-20  103  	struct msm_drm_private *priv = drm->dev_private;
f97decac5f4c2d8 Jordan Crouse 2017-10-20  104  	int default_prio;
f97decac5f4c2d8 Jordan Crouse 2017-10-20  105  
f7de15450e906ed Jordan Crouse 2017-10-20  106  	if (!ctx)
f7de15450e906ed Jordan Crouse 2017-10-20  107  		return 0;
f7de15450e906ed Jordan Crouse 2017-10-20  108  
f97decac5f4c2d8 Jordan Crouse 2017-10-20  109  	/*
f97decac5f4c2d8 Jordan Crouse 2017-10-20  110  	 * Select priority 2 as the "default priority" unless nr_rings is less
f97decac5f4c2d8 Jordan Crouse 2017-10-20  111  	 * than 2 and then pick the lowest pirority
f97decac5f4c2d8 Jordan Crouse 2017-10-20  112  	 */
f97decac5f4c2d8 Jordan Crouse 2017-10-20  113  	default_prio = priv->gpu ?
f97decac5f4c2d8 Jordan Crouse 2017-10-20 @114  		clamp_t(uint32_t, 2, 0, priv->gpu->nr_rings - 1) : 0;
f97decac5f4c2d8 Jordan Crouse 2017-10-20  115  
f7de15450e906ed Jordan Crouse 2017-10-20  116  	INIT_LIST_HEAD(&ctx->submitqueues);
f7de15450e906ed Jordan Crouse 2017-10-20  117  
f7de15450e906ed Jordan Crouse 2017-10-20  118  	rwlock_init(&ctx->queuelock);
f7de15450e906ed Jordan Crouse 2017-10-20  119  
f97decac5f4c2d8 Jordan Crouse 2017-10-20  120  	return msm_submitqueue_create(drm, ctx, default_prio, 0, NULL);
f7de15450e906ed Jordan Crouse 2017-10-20  121  }
f7de15450e906ed Jordan Crouse 2017-10-20  122  

:::::: The code at line 114 was first introduced by commit
:::::: f97decac5f4c2d862e5b848694e3ffb29fc8acdd drm/msm: Support multiple ringbuffers

:::::: TO: Jordan Crouse <jcrouse@codeaurora.org>
:::::: CC: Rob Clark <robdclark@gmail.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
