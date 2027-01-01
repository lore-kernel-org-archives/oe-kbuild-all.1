Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798813253;
	b=t7GAGqp5IQndOXUUi3wU/RkQJeC3Ym4KOc89NN0DWTmMTJ9uXea5ESqZ2HmI/52rWYLR
	 o7ghl3G2Qf/EFX+44GtW4vGRbLcfeCNl9gYedRjltLP6/JvirPTGXcAVd6vIocHfq8D0U
	 6m9nLIuccGdVYLpAbpUTFSGQLKbXilVUvz1wqnyfo1OtHbPF96CQA7xnUqIMnHQysKW/2
	 Gi0nKUMPDa/8wBQyFjmhrHk7krv1+Ag/b55LlwDQqsjEp/6AEttcnr0JODufhXZHIKj/M
	 eS4ba9VK5TPuW0lSuzGVQiJRWgAVSoCZjDC462J69mEp7TxqDz+CuEQde2dqHjqwv5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798813253;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:Cc:
	 Subject:Message-ID:User-Agent;
	bh=G94RxodY/ww0h+u5VwLdNx1aS+LXmv4FIubbaO299D8=;
	b=jThQ50SQEaty5QSFggMnlbu9DJol5XxpP31Qp/i+URbvbJ93zaz8J8iaWd0ZQg87dLxh
	 27pNpTQ4w4ZTFbhtPs9A3sVXRieHT80Mo4el8kNIBWgyTOXZHmZ9GywaR74hFq2CLgoj2
	 op6u31p6Von+tJhiryFubxjQnai8UMaOCc5RkxQIX6IBC7h6ggrzpGSXSDn2e1GzPD/k0
	 kEP3OodSK7n1I5ARbXUQg1chYHavntcyewXMs5GqaF6hmDQfQwfA3P/a4mt8bEF3UPyGl
	 8phu/b6G2ZXLC/6joyItxu/pW3OT62B48vL73ecRPRXLEPLs+ZIM3wI/nEL58Nud9kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mDKhbkuJ;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DD55606A687
	for <oe-kbuild-all@lists.linux.dev>; Fri,  1 Jan 2027 14:20:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DD55606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mDKhbkuJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798813253; x=1830349253;
  h=date:from:cc:subject:message-id;
  bh=G94RxodY/ww0h+u5VwLdNx1aS+LXmv4FIubbaO299D8=;
  b=mDKhbkuJdy5zx1mZwmdSUTpr7CgTafbYetAzPr3LrXxr8SWV8oj/8E/O
   MBWtMK1Mv9MW001GNKS1T6Uucym26OZZy/C5oIjxqumzng4pMf5No7N3q
   HIQVVkgelIxmfOFVxQ61O3kOdh459VNFiUajYl5EvLp7OTEFqI+vQFIS4
   D8WuWGYCZ5T4cjUupyW+FCjMXWwn09NPeOakKRz2S83TiR3yxI/izBX6h
   IKvMPQ+sCVKlo08E2vY/D1HqbEk8JoFC8IUdGDiQBrKykTL6Xe41fQMqQ
   5I3mown89XZabz6SYCwUbsZR7gaELhB6Vrjdrch7WTunlOnukC+pemVYY
   w==;
X-CSE-ConnectionGUID: KYQkNjjbS56UraBpBL9fBQ==
X-CSE-MsgGUID: RRrHPwgLRBCqJ5v1pAbI6w==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7593435"
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="7593435"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 06:20:51 -0800
X-CSE-ConnectionGUID: 9NwuBIwmSF2EkOqDNz6+Jw==
X-CSE-MsgGUID: YH8yzwXsSA+Nfh5JadgwFQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="21045270"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 01 Jan 2027 06:20:49 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjdUt-000000000xN-1QV8;
	Fri, 01 Jan 2027 14:20:47 +0000
Date: Fri, 01 Jan 2027 15:20:12 +0100
From: kernel test robot <lkp@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Xu Yilun <yilun.xu@linux.intel.com>,
 Jonathan Cameron <jonathan.cameron@huawei.com>
Subject: drivers/pci/tsm.c:283:1-20: __pci_tsm_unbind() asserts
 &pci_tsm_rwsem is held but lacks __must_hold(&pci_tsm_rwsem) or
 __must_hold_shared(&pci_tsm_rwsem)
Message-ID: <20270101151351.mOzhqLUf-lkp@intel.com>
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
commit: 50cbec192f5317e29be993e2a634bbbdfcf0230e PCI/TSM: Add pci_tsm_bind() helper for instantiating TDIs
date:   1 year, 2 months ago
config: powerpc-randconfig-r2100-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101151351.mOzhqLUf-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb355030bceb5b8d6740700b9202e2f3864d9a0)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 50cbec192f53 ("PCI/TSM: Add pci_tsm_bind() helper for instantiating TDIs")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101151351.mOzhqLUf-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/pci/tsm.c:173:1-26: pci_tsm_connect() asserts &pci_tsm_rwsem is held but lacks __must_hold(&pci_tsm_rwsem)
>> drivers/pci/tsm.c:283:1-20: __pci_tsm_unbind() asserts &pci_tsm_rwsem is held but lacks __must_hold(&pci_tsm_rwsem) or __must_hold_shared(&pci_tsm_rwsem)
   drivers/pci/tsm.c:368:1-26: __pci_tsm_disconnect() asserts &pci_tsm_rwsem is held but lacks __must_hold(&pci_tsm_rwsem)
   drivers/pci/tsm.c:659:1-26: __pci_tsm_destroy() asserts &pci_tsm_rwsem is held but lacks __must_hold(&pci_tsm_rwsem)

vim +283 drivers/pci/tsm.c

   272	
   273	/*
   274	 * Note, this helper only returns an error code and takes an argument for
   275	 * compatibility with the pci_walk_bus() callback prototype. pci_tsm_unbind()
   276	 * always succeeds.
   277	 */
   278	static int __pci_tsm_unbind(struct pci_dev *pdev, void *data)
   279	{
   280		struct pci_tdi *tdi;
   281		struct pci_tsm_pf0 *tsm_pf0;
   282	
 > 283		lockdep_assert_held(&pci_tsm_rwsem);
   284	
   285		if (!pdev->tsm)
   286			return 0;
   287	
   288		tsm_pf0 = to_pci_tsm_pf0(pdev->tsm);
   289		guard(mutex)(&tsm_pf0->lock);
   290	
   291		tdi = pdev->tsm->tdi;
   292		if (!tdi)
   293			return 0;
   294	
   295		to_pci_tsm_ops(pdev->tsm)->unbind(tdi);
   296		pdev->tsm->tdi = NULL;
   297	
   298		return 0;
   299	}
   300	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
