Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795960640;
	b=kVm7jhhA7AMk/t8msCvzQnYzqGzjzN6velN6otNXi9lTT6+DV0vZ4jvUK4wNlDiq9bSb
	 leRepybbzJ7P2QsdTF1IVINwqEJhbBN3/fRs9vAVe/VjwTyDE4EZYwmcpwoYLYNGtLeQV
	 abcqZrD+/HVfuXqNsjD+toofbopouk8ApVyO6RxgBD6tG3Uq0klWAWD6FF2Nf4TtHU7jt
	 YcJBE1t5F9xcikZ6iMpaT+xvVS9TTITh/PqfPn1ffXMtA7cy8aZDlCHmZleALVXwKfAzf
	 pKR+q18GCBmFmvF4n8zuc0uBhlIeUQJzYUAEFCRlXWkymztQBGnKSGaZf+noI+yys/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960640;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=jv7KCOokDq2curZTBo+9jz0MTrP3GlHlr0bPhqWkEps=;
	b=oaeyZ4EGIVNQ4hjnTDENli9ECz7SVRt8tNcYBR6ByNAIt+Teh1VzrenSKlHSMr4rcllR
	 /uM+FZ3hTPz7n55nfizCRbnb21RHwuuBkTbpyTtA/BZP+RcPmvZF9uuAK8/+C4LlJVBe9
	 s64Pe2tAOkr/Wawj3e/ueVZndC2zSc42PhvdZkxc2xHL5g6Lpd089k6kx2MUbYMkmpTX+
	 t1fIZ3VC6ABhIrZj9jSxzihmEd8m4uI9xLvnaBDoOvIrQsArqGD87n0ZsvRYkLAHYP5TY
	 8Gab9CiiL8M579LFucUHAsqISWLRlkceF36k9QDpftvFGQ7QSNmDbK5yRH/Wc8GRHNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jXKjNJBD;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECD90606A325
	for <oe-kbuild-all@lists.linux.dev>; Sun, 29 Nov 2026 13:57:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECD90606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jXKjNJBD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795960640; x=1827496640;
  h=date:from:to:cc:subject:message-id;
  bh=vjS3PSIha23lbSeY04ghjddnJ1SBfZa3edfktL8HpMM=;
  b=jXKjNJBDfO/GTvCt6YpEzCDvNW04XXy/nEGMywQB0b1P+IaDbFIYDevV
   dzOVtaDwy6UifeGp1UUz3a7KIshK4xc7K/NAe2uVtj/Gvb1sUhGEk8hUw
   4WtYS57w9eaVkGFRn1u22IC0x8+Eau8udIaPWeqBXtbfkLHeCq88tExkA
   ZIDGdRSgu2n0WFK7su3e7hWQuSld2XQIiFGdOPGStnkYItdCGtikS5p7M
   ZStifkFpGtj7HtBsI8+vz3RloFpfo5rKQe9O9JfkHQcow/jMF1Jr/mYss
   qlMWzrWuADkQTb7JcfCqNr+Hd1s1qmc5RaMdFTv10rGPhD/CiMj5TvAyC
   Q==;
X-CSE-ConnectionGUID: afdTW35iRam9ghhGkhbafA==
X-CSE-MsgGUID: onx3gCv1T9CyObuld/X6SQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4801649"
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="4801649"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 05:57:19 -0800
X-CSE-ConnectionGUID: 9Dn8qhaBTNecbgWoDMGlUw==
X-CSE-MsgGUID: /UaGIDknTO+P5lvjMVXS9w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="12729803"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 29 Nov 2026 05:57:18 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXfP1-0000000014U-2e8y;
	Sun, 29 Nov 2026 13:57:15 +0000
Date: Sun, 29 Nov 2026 14:56:53 +0100
From: kernel test robot <lkp@intel.com>
To: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [kkdwivedi:reclaim-ext 238/249]
 zswap.c:(.rodata.cst4+0x3c4): undefined reference to `memcg_list_lru_alloc'
Message-ID: <20261129145019.WrRHv5du-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/kkdwivedi/linux reclaim-ext
head:   6b721024b59ae84266e5c2b29fd390ba4fa9c362
commit: d364278c2636a6458ef09d065b1570f4c033e1fb [238/249] mm: Let zswap store a folio in pieces
config: parisc-randconfig-2000-20261129 (https://download.01.org/0day-ci/archive/20261129/20261129145019.WrRHv5du-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 14.4.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261129/20261129145019.WrRHv5du-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261129145019.WrRHv5du-lkp@intel.com/

All errors (new ones prefixed by >>):

   hppa-linux-ld: mm/zswap.o: in function `.LC761':
>> zswap.c:(.rodata.cst4+0x3c4): undefined reference to `memcg_list_lru_alloc'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
