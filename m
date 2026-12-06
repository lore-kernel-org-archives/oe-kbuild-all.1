Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556538;
	b=Lom9zeI6dfLoafBHmGy35ZRV91OCkDF0RYqBJRM758YGmBbj7//afer1cuGHo94BURBB
	 mvfSv4c+BF5vOxAAVbL1iOxfKu1aZNzMRrELoJkSf5peXC+IhVW16anDZDZ/ShfnHzJAe
	 E1ELLakM94u1WGYo9Rf+MJqcuC8loZSN4d+Fv3IFfAQoMdPQjo9YiC4RcAKakuApkz5x2
	 8+CKYT9HUchDxSwbegE5RweEEIuxizxRRdOD5ShG+04qTSs3GXT7uVq42MDzlX8I4cysO
	 SdgxO7TY+YEXblJNYT/4Ch2gJPyjCJpoeJrGIWf0afSRaH243HSNB1fiEBPQ3GLNyUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556538;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Wi70TTjD371F86NmDpayRIGYfJS2Xs1LrqP/mTyguqs=;
	b=TIbTXbmDekdkIDO7HqTlVoTTOQi81DaiHoFN//NyJoa+S3+W3l5hp+XnqdAKju+PJFgT
	 3pDbHrBATIS8vyk25k7cgWwoi9WL4p/U4R6/oHuddmrX9kJ3874i2PvtRmQX72ITsZkV6
	 zPmKMog56CbQID1xViAmqWrRRoKgb4I2xCxE/TqulVUgJSvGTyzpdMMsohDIWJcl46Vj1
	 5wX6lX8iIgdZDFsYDmhdvpn4+N/Gj/D2CTbAflVq12HGygl9EcUJO9imNVIke/azvNxOt
	 NfGim1jTMg8O6rLqznHmf5OKmwvXQwDKKdk/X9V5IYlFWipIiRziT17zKzhWb7L6/Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JfEKvJ4G;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64CE8606A682
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 11:28:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64CE8606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JfEKvJ4G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556538; x=1828092538;
  h=date:from:to:cc:subject:message-id;
  bh=Wi70TTjD371F86NmDpayRIGYfJS2Xs1LrqP/mTyguqs=;
  b=JfEKvJ4GB1ukYx8mbusKibNqDfeHEquftwMWK2DLHo9WmOC/yC6OWjFQ
   do8+0JQQC1UqDBsjn6JfK5BZpFg+k4CRK31gH4IXVmAvi0Nr2OsDQoikE
   cw8/xI5JzVtwdrJ40U7wWptNe0LlfVj9zqM0Rt0K9aRDIz69cwdBuJ28q
   oO5y+aqVOCa9qQ92tgfVKXjWvMW3S3CxkK6cSreKTAOMKTgRkNuleoBuR
   jL8lHk7SELRgGbVUBbw1C6sQ7k6L7Pv1nfM44QkKogUtUw9oR2hFzLQ40
   ROEN6SYhjBAk1Fq0nnOxgMh/eR7Nab50opcg7lZt11dN6T4ib8pcdzRS6
   w==;
X-CSE-ConnectionGUID: bD9eE+B5QzuNtU8tNADejQ==
X-CSE-MsgGUID: QJkwtmLMRyems1KROAOgMg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5393296"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5393296"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:28:56 -0800
X-CSE-ConnectionGUID: 9KLLWQD3QFKjAtuSlWj5zw==
X-CSE-MsgGUID: 35RXrkO7Ruq4Ka1pa+8mMw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5930799"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 06 Dec 2026 03:28:54 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAQG-000000004vu-1s1c;
	Sun, 06 Dec 2026 11:28:52 +0000
Date: Sun, 06 Dec 2026 12:28:20 +0100
From: kernel test robot <lkp@intel.com>
To: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [kkdwivedi:xrp-ext 108/110] block/fops.c:103:3: error: call
 to undeclared function 'bpf_coro_keep'; ISO C99 and later do not support
 implicit function declarations
Message-ID: <20261205021602.9ByBxrfc-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/kkdwivedi/linux xrp-ext
head:   173ab3cd17e4ffab067e2efa90f62f90891f1e59
commit: d6125f8aa59865d8f7553cd02ef50106da760043 [108/110] nvme-pci: Chain the reads of a coroutine as XRP chains its function's
config: hexagon-randconfig-2200-20261205 (https://download.01.org/0day-ci/archive/20261205/20261205021602.9ByBxrfc-lkp@intel.com/config)
compiler: clang version 20.1.8 (https://github.com/llvm/llvm-project 87f0227cb60147a26a1eeb4fb06e3b505e9c7261)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205021602.9ByBxrfc-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261205021602.9ByBxrfc-lkp@intel.com/

All errors (new ones prefixed by >>):

>> block/fops.c:103:3: error: call to undeclared function 'bpf_coro_keep'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     103 |                 bpf_coro_keep(xrp->frame);
         |                 ^
   block/fops.c:103:3: note: did you mean 'bpf_coro_run'?
   include/linux/bpf_coro.h:86:20: note: 'bpf_coro_run' declared here
      86 | static inline bool bpf_coro_run(void *frame)
         |                    ^
>> block/fops.c:104:3: error: call to undeclared function 'bpf_coro_destroy'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     104 |                 bpf_coro_destroy(xrp->frame);
         |                 ^
   2 errors generated.


vim +/bpf_coro_keep +103 block/fops.c

    94	
    95	static void xrp_bio_put(struct xrp_bio *xrp)
    96	{
    97		/*
    98		 * A coroutine whose read did not complete through the driver, one that a reset or a
    99		 * removal cancelled, ends here: nothing will resume it. The read holds the program, so
   100		 * bpf_coro_keep() takes the one more reference that bpf_coro_destroy() gives up.
   101		 */
   102		if (xrp->frame) {
 > 103			bpf_coro_keep(xrp->frame);
 > 104			bpf_coro_destroy(xrp->frame);
   105		}
   106		bpf_prog_put(xrp->bpf_prog);
   107		put_page(xrp->scratch_page);
   108	}
   109	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
