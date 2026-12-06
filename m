Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556537;
	b=1o6gaH8DT5bzUSGejSdLjmwmkoLGBQvH0nQb7pzcYVC/NEcKssmG9OYlR/hvSmzdllV+
	 tePrWJW1gkiUlWFswPTYmETxqZQFQvSiRsIZyMSaZIVqI6RttztwXRyyx6uxU8fs2aaOY
	 UYM+aTwKbwz04bWctLS8WpfcCT792L/gyUy6tt4udkZo3bt1njAXyQo4Suu4bYbtwd4Wj
	 A14EFyrNPHcaTVB2D8jaylSSYu98JucHhACYlIq0CfqvePywMvNFVjAbn5LTwiZtRk3ql
	 vhRFIl0BW5mRttyOz4mYf6yahTsJky2xIoJL++R0tHT49fO6/hpFsOgkueJF57C3Exg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556537;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=kw4duq/VtWn/zoa7hwggNaiHyhh54eCuNQEXb5w7aDE=;
	b=LcxHI/AhuXxqA6rQqrG8qwjDeXbyAcHD5apx52mTqz4wxfQrxVvI1IvFJ6DjNFuCqsYY
	 RhFCvdWz7BwczBEQGqrdKp0/8sUS7QaULPn6sugf1cv3efe1FyLnOvTD+NQtIFmk8s+Ni
	 pk8A5tslEz7DyDOLiGx3Cst6uMd/1tSLouzYPSMo1zQ7/SeRRHI/ILJmsR370+X7wlWdy
	 F/ThkFy7f3WBbo84t1dknqLvE8IADxIejyWTdQjIqzdAGqpUQgiaEvzIgLt8dlEzVtwTh
	 WZ2rw1zl59Z4r/njWrELkQsSUwiTJmpxE7WjX6pZwLxVxBost8ys+aG7gK/Rf4kJ+VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hZBOzorc;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F6EE606A31F
	for <oe-kbuild-all@lists.linux.dev>; Sun,  6 Dec 2026 11:28:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F6EE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hZBOzorc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556537; x=1828092537;
  h=date:from:to:cc:subject:message-id;
  bh=kw4duq/VtWn/zoa7hwggNaiHyhh54eCuNQEXb5w7aDE=;
  b=hZBOzorcRaAZl1tu86IWV8L2mUwGnrfkzKXXZCqANHtOSxEesgnbWZpH
   nbi92FqhgUCXraRsF3EwCFFBvZJpVmCNo0nzLVQb63XPPr5UQDQ+Pm/3N
   hjxsPET4/BdA/oR2POPVwmd6++LU+iplk0Bm1sgKx6nSjEA9ks096GzLX
   pM5Fe3VvAAQeP6EJRjImOFTCxUq+YWp+6JuxnTbPDIIsSBKWsqZzP+2hl
   pCcM6xg89S6KwlUbjc4U9jk1XZTi1Qx8emvTJg+oIJILUzGfD4mp1VU31
   IWxnmMa/DX0IgHwdBcuNRa+yrEIvyJZ8Q4cTYI5R3ZYQVHvuBlAp04Jc3
   A==;
X-CSE-ConnectionGUID: VsyhlsO3RzukBqC7xQwOfg==
X-CSE-MsgGUID: U3LlJ8gaSwi8UlIJBfsZyA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5498694"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5498694"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:28:55 -0800
X-CSE-ConnectionGUID: C0PskAevRQOC9Dd4XfSLlQ==
X-CSE-MsgGUID: dtPCDmsEQv2JZoYzsOb/nQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14804097"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 06 Dec 2026 03:28:54 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAQG-000000004vq-1gX0;
	Sun, 06 Dec 2026 11:28:52 +0000
Date: Sun, 06 Dec 2026 12:28:30 +0100
From: kernel test robot <lkp@intel.com>
To: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [kkdwivedi:xrp-ext 108/110] block/fops.c:103:17: error:
 implicit declaration of function 'bpf_coro_keep'; did you mean
 'bpf_coro_run'?
Message-ID: <20261205052326.heRDzzZW-lkp@intel.com>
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
config: arc-randconfig-2200-20261205 (https://download.01.org/0day-ci/archive/20261205/20261205052326.heRDzzZW-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 12.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205052326.heRDzzZW-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261205052326.heRDzzZW-lkp@intel.com/

All errors (new ones prefixed by >>):

   block/fops.c: In function 'xrp_bio_put':
>> block/fops.c:103:17: error: implicit declaration of function 'bpf_coro_keep'; did you mean 'bpf_coro_run'? [-Werror=implicit-function-declaration]
     103 |                 bpf_coro_keep(xrp->frame);
         |                 ^~~~~~~~~~~~~
         |                 bpf_coro_run
>> block/fops.c:104:17: error: implicit declaration of function 'bpf_coro_destroy'; did you mean 'bpf_coro_run'? [-Werror=implicit-function-declaration]
     104 |                 bpf_coro_destroy(xrp->frame);
         |                 ^~~~~~~~~~~~~~~~
         |                 bpf_coro_run
   cc1: some warnings being treated as errors


vim +103 block/fops.c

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
