Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796281911;
	b=EDDl7N6FnjpfV0wvRUR2VjXq9GX0GcB6BIY+hfUFLl690px9yNYu5KaX44yfmDzwFitX
	 1gcZ8a3R9up/jrp/+URC+VwZ9rDhIvUfnI2Ks9kHLDTmwBy5h2MtDuTy0UCxfkcWFeYXh
	 OJWFwrv3BF66RsPpGfWLBr0Ws36M8q2WnjDcaP6XrFxpWXgyxpvRi+FAcHdSu2pLOcQUI
	 VA1QL1IZ3AkIrgNMtBjuUF7qsdln0VSd4NTT14oPV5qO4+o+VdZ5vYszIEHqMbGvowrFY
	 3Hazn/gBwEJfgzGNRWrQjl+QztpBb4z5sjuXcfFq2S2aXvu+5dhLaDAueZCd8RDOlZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281911;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=WA2UR7Dzv+d5xUokkk81UjG1EARKG3AD3E/SdYVm2Xs=;
	b=nK56yMwOAoVZ8nO6aX5tRK7afSeQdRqj/xRSXSkKRo5zejUey4xnBz0vVWqQdMy0z51P
	 th+5a2JJZWSmGpSPtzzTNCuoNSg+nT2XYX0V+O4AB4jO9uwCGku79A7abQgPhAh3gRD0W
	 frMr7GfKXY0AqnT5AWPgIOrIgq4g0c/mvXOlUQsOK0dIy1tuZ4Fcamio+PO8GWj1KUIxm
	 cyRJAwKo+x/owzxDVXxGptWES9o04vOBQMw5ngDD34ukEfcwnptzn9zcNwanGA48PQa2x
	 f+1ECkKx3rRInUaTLLSk9gNMFCb7TUA4o4Za6KlmOA6H88CSpcT4Xx4P00qZRRVY7AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mJGSWPow;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96AE0606A322
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 07:11:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96AE0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mJGSWPow
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796281911; x=1827817911;
  h=date:from:to:cc:subject:message-id;
  bh=WA2UR7Dzv+d5xUokkk81UjG1EARKG3AD3E/SdYVm2Xs=;
  b=mJGSWPowC5RVlfz2uPd4Do59z/C+wKniqi0/5x3Q/TqomLTjkyYunPDS
   Z4cqrACrquMc7gzWUmYPjt+JZdEBzisGJVbn7WJC2vbSqD5EyupqBx6AQ
   2hBhBt/6m8qTLWkLe9N2GdzKbLq8/Am5s0ws1R9O4eyj+49+fQuofjxOl
   VDtfsuy0QXB7AtvzYOVypoqibZRCxX6P6wVBJ+PAkm5OWKdW3WTBKUCj3
   3lSFl6d4C/cAP7SZfOi0/LDpXofXygVYZ++D+KUAocbq5ywhvzFPPXN91
   9dPGBcJv2AAsdgwmn7zX5gdQGgnv1dmysfrmeod2VYMRSmbMCwQ30BLWi
   w==;
X-CSE-ConnectionGUID: JfCV/Md8QUGlV8/Oc4TlqA==
X-CSE-MsgGUID: ITKxhvM8QzS+4SqgWDFSug==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5232983"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5232983"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 23:11:50 -0800
X-CSE-ConnectionGUID: OJjnkk/bQjeSqAqY0VaN2A==
X-CSE-MsgGUID: 5xzutmhKSEaQEq9VAduEZw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="15384471"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 02 Dec 2026 23:11:48 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ0yn-000000003a6-31oN;
	Thu, 03 Dec 2026 07:11:45 +0000
Date: Thu, 03 Dec 2026 08:11:08 +0100
From: kernel test robot <lkp@intel.com>
To: Brian Cain <brian.cain@oss.qualcomm.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [bcain:hexagon 32/91]
 drivers/rpmsg/qcom_glink_shmem.c:369:9: sparse: sparse: Initializer entry
 defined twice
Message-ID: <20261203080633.yTDbNmin-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/bcain/linux.git hexagon
head:   759b718a4cefd3c5659c620e673e1b19ebff9b12
commit: 404087dd1816a035c16f179f6e73bdb236f07271 [32/91] rpmsg: qcom: add a GLINK transport over shared memory
config: microblaze-randconfig-r2307-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203080633.yTDbNmin-lkp@intel.com/config)
compiler: microblaze-linux-gcc (GCC) 8.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203080633.yTDbNmin-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203080633.yTDbNmin-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/rpmsg/qcom_glink_shmem.c:369:9: sparse: sparse: Initializer entry defined twice
   drivers/rpmsg/qcom_glink_shmem.c:374:9: sparse:   also defined here

vim +369 drivers/rpmsg/qcom_glink_shmem.c

   367	
   368	static const struct of_device_id qcom_glink_shmem_of_match[] = {
 > 369		{ .compatible = "qcom,glink-shmem-edge" },
   370	#ifdef GLINK_SHMEM_RUBIKPI_HOST
   371		/* The RubikPi 3 host describes the link with the old snull node. */
   372		{ .compatible = "qcom,snull-eth" },
   373	#endif
   374		{}
   375	};
   376	MODULE_DEVICE_TABLE(of, qcom_glink_shmem_of_match);
   377	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
