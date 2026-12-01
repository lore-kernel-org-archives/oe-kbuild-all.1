Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130789;
	b=vR4zD7RUZLIf0M2AvReEu0VSNgTvDr/+nmOdQBLoVoV0RpqLd9+LiZHOrzFz6gTV3rk8
	 vPPUhMAPfImilxjNxyyiH7Z9mht7r1T0U+1tEmeQR3TqK11ZxTeeJRryGnOUoW31Kfsnk
	 ZBdDTf7TkVhHBHuuveVPrAHy1xjT2mbap/uJQM83fn1YKCyE5UFlPGhoLBVyoh4u3aZDk
	 tM+TPz1Snb5JoLl8Lyzrv7P9SAD1eTwLcbo08GkOsl7FhO7h3VL55c6fAO75YxbHXTScz
	 TPvoLuNBexIBXpOFVkUd/JxSu2vNHcVDn3BplVZKjMZ59FtGoJjRp80s9gUKT3gss9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130789;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=54LjzHgq0y02aBzTrOPi0MOjlXLMoFIJb6z5BzPdjEE=;
	b=sAOlgmLWbnFkGQJ02G6ebBlxUIRhLBqVurzfiduIAKM7wRSkOJ9a9yRMKxeR/gPrYYWy
	 3OvR7TKrq5Mq1uegVqYAA4kyZtG9XQVdbf3l6NvlJwOUy8QYcVaakGgCoapfgTHaCO2w5
	 SLDH9G0MBLXSa3IKU1P0773H8uqNMPd/zhDgfUh1JKgabIDcQ1Fx/AiLOFMPMxKd/ESzg
	 DMtpeg+YkofOJnkRQ/ZatQKUKMDuhYPqOonzfZWsM2vzAcZY4vFGqa+AHLaqmlUZwFBBM
	 QL+WD8OFQEAFwcmX8FCCIN5UOq2yGFArKcUE22UtXV6BsefwQKuECw4FydalESipUig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ieSuN5TB;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52937606A320
	for <oe-kbuild-all@lists.linux.dev>; Tue,  1 Dec 2026 13:13:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52937606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ieSuN5TB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796130789; x=1827666789;
  h=date:from:to:cc:subject:message-id;
  bh=54LjzHgq0y02aBzTrOPi0MOjlXLMoFIJb6z5BzPdjEE=;
  b=ieSuN5TBkJVeU6INgHu6uRi4jvy5yqQDXHgfL/1ZX2872dqHlgxWqDSi
   S2o5kDYLalFVnEleHXKZKkp2Xm/YGkZgfEiHYYCO23HBiV1OmyBHf24vU
   pUVL5f4XkD+ohbwfNuN+2Aud8xq/Bviz+hpFVJZ/QwISDZhSXPeg1V/Yo
   qITTYoC0+dcyfk/kkrpMLkLRBYrp/qoVitr8bz1h+PwOG6RbHrZfrR7d4
   mDUqgjpDk1x6WKm2uVx1JtAIrN3MF7iQK1/Ne58Qy2bhz9Ly7W4raYDxe
   NG0kYVTH7n23nPOiww1BkT3VprIj8Ru+6lcpY4/KKGbfKY6rbl3z53Azp
   w==;
X-CSE-ConnectionGUID: dI6iGYXLQfuV5fNw6IeBOQ==
X-CSE-MsgGUID: O5BuM4fGRoqnmL1Lzb3xRg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4851000"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4851000"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 05:13:00 -0800
X-CSE-ConnectionGUID: 6RkvFCO5TwyV14Hky++rzQ==
X-CSE-MsgGUID: 791W9YzeTF6GiXoKOI4c5A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13527978"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 01 Dec 2026 05:13:00 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYNfF-000000001eI-0aDj;
	Tue, 01 Dec 2026 13:12:57 +0000
Date: Tue, 01 Dec 2026 14:12:49 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android14-5.15 4/4]
 drivers/remoteproc/qcom_q6v5_pas.c:101:9: sparse: sparse: incorrect type in
 argument 2 (different address spaces)
Message-ID: <20261201140801.gJB1Rb8k-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://android.googlesource.com/kernel/common android14-5.15
head:   b293e254c8bede0d9ce3793c35ee7d9507080c9f
commit: dfc82cefe7e475a84df64dcdc14ffa5da630921c [4/4] remoteproc: qcom: pas: Adjust the phys addr wrt the mem region
config: arm-randconfig-r2310-20261201 (https://download.01.org/0day-ci/archive/20261201/20261201140801.gJB1Rb8k-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 31d2179357f4fa69013af12b6480307c9ce750d4)
sparse: v0.6.5-rc1-21-g84ec0658
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201140801.gJB1Rb8k-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261201140801.gJB1Rb8k-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/remoteproc/qcom_q6v5_pas.c:101:9: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void const volatile [noderef] __iomem *from @@     got void * @@
   drivers/remoteproc/qcom_q6v5_pas.c:101:9: sparse:     expected void const volatile [noderef] __iomem *from
   drivers/remoteproc/qcom_q6v5_pas.c:101:9: sparse:     got void *
>> drivers/remoteproc/qcom_q6v5_pas.c:86:6: sparse: sparse: symbol 'adsp_segment_dump' was not declared. Should it be static?
   drivers/remoteproc/qcom_q6v5_pas.c:413:26: sparse: sparse: incorrect type in assignment (different address spaces) @@     expected void *mem_region @@     got void [noderef] __iomem * @@
   drivers/remoteproc/qcom_q6v5_pas.c:413:26: sparse:     expected void *mem_region
   drivers/remoteproc/qcom_q6v5_pas.c:413:26: sparse:     got void [noderef] __iomem *

vim +101 drivers/remoteproc/qcom_q6v5_pas.c

    85	
  > 86	void adsp_segment_dump(struct rproc *rproc, struct rproc_dump_segment *segment,
    87			       void *dest, size_t offset, size_t size)
    88	{
    89		struct qcom_adsp *adsp = rproc->priv;
    90		int total_offset;
    91	
    92		total_offset = segment->da + segment->offset + offset - adsp->mem_phys;
    93		if (total_offset < 0 || total_offset + size > adsp->mem_size) {
    94			dev_err(adsp->dev,
    95				"invalid copy request for segment %pad with offset %zu and size %zu)\n",
    96				&segment->da, offset, size);
    97			memset(dest, 0xff, size);
    98			return;
    99		}
   100	
 > 101		memcpy_fromio(dest, adsp->mem_region + total_offset, size);
   102	}
   103	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
