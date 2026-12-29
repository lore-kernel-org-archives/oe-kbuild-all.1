Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798564866;
	b=LN+wmbMC2GStmhzS+G80R82UT2WpYlyP/0v1f61gN/xkgD7ZtZ/JkPtM9HLo0mQB1nlO
	 rLLsf4cWQ+mVXzFrjfYKJU8/h0RvLBHVSrDUWuo54zXg6ZL7+L0m+u1QnbhZdSEU18Me1
	 3JRpYq8qj+oPOrY3kERjBjbGDfJkECPi985HhWMpvD7vQhZklBRA6QI/YyaLP+b2HA4C0
	 q0lR9OsFpiUUTnLujuJtc0VOJN0J17MmzF0+Tok3doI0SkgPVKTk+RS9TrG//vn+yL5w8
	 hXjW+vxl73eH+JxGHFa7i3qajUFE1ktvmsU30hIj7k+J29Mw7ewHtPq7XUahj1clIFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798564866;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=LKCPEu00rbRZzlpvWTJiOwoGe6aS7FuDz7NfaJzasNE=;
	b=G/tYjV/YnSND+GVfSSvvhHIBwCPOv+LvAaRd+hljwVm2yJJgMVUU+oFuQi6JLRF880st
	 NVjQWnEWRk3IFTxFNSku5W/C1qnKXpWs/flOnmxJQsM+zkpY8bFxd/mE3XBqMTRWujIFR
	 e4YIdXTTApM+UvdkKlQJBLELHSw1KV7NSF5E9CVMa5LerWy64cfvfsaML0CNLivFo0x7o
	 7gQM1sv2wks0jGQjlVJHqsIX1ymbFcvSK2Bmsej5nlmXqzq+hqHo++RctFzp6kLAN0T14
	 5ln5bSJ40pP2h3asGnwIigf2nXhEJV39OZbwWU1the3EBq9GZh4eZWrcSdeylcI6aug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PJnrs1bt;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73A2D606A31F
	for <oe-kbuild-all@lists.linux.dev>; Tue, 29 Dec 2026 17:21:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73A2D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PJnrs1bt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798564866; x=1830100866;
  h=date:from:to:cc:subject:message-id;
  bh=LKCPEu00rbRZzlpvWTJiOwoGe6aS7FuDz7NfaJzasNE=;
  b=PJnrs1btQEN/+Z3aZCcRgvaCGxUonFHGxZSms3pUWjnhZjd1+uSfNnuX
   ZTr4ol+8Pu4SS5g+QBKU1kZWtsMcokaRPrlihiLfw+MF83IB1r2NFkS/q
   z7SVn2x7JVUZG/4C+yX21q8cI6kYm4Sn/ok8XwyUdea8c5TSpVYJiXrCn
   slMsTewUE9bP4LJjXs+wt0qKJP7troQOh5lAB0HR4DdDqBz0nsmthoevh
   BSQjihy7QbpXSQ5XGyD4Jt0MTCpZseZ1a18WYQzf3vFRUabQPwilxHwX4
   XF+kxtEIsRyMzAFUalKa0FXlgDaWBILYrUovYebdA9lSdZ7umo7DC58fn
   g==;
X-CSE-ConnectionGUID: tFPCbRcpTX+EBER4Z0oGoQ==
X-CSE-MsgGUID: YIwQG8+qRMagWc4oA217jw==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7384427"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7384427"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 09:21:05 -0800
X-CSE-ConnectionGUID: fOCcRjNbREigCjHzMF6X3g==
X-CSE-MsgGUID: mz8p8ETRRl+Vd/Agee5Peg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="21024231"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 29 Dec 2026 09:21:03 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiasf-000000004Hn-3H2u;
	Tue, 29 Dec 2026 17:21:01 +0000
Date: Tue, 29 Dec 2026 18:20:09 +0100
From: kernel test robot <lkp@intel.com>
To: Frank Wunderlich <frank-w@public-files.de>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [frank-w-bpi-r2-4.14:7.4-main 173/204]
 drivers/net/ethernet/mediatek/mtk_eth_dbg.c:43:12: warning: variable
 'dbg_show_level' set but not used
Message-ID: <20261229181033.LWmfbNNw-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/frank-w/BPI-R2-4.14 7.4-main
head:   cf4fe46caf95da51aeb8c665d9a845450e0e457c
commit: 338392bf9b27add7a2cc8ca0d374813214c5c2f8 [173/204] mtk_eth_dbg: fix some sparse errors
config: riscv-randconfig-2000-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229181033.LWmfbNNw-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261229/20261229181033.LWmfbNNw-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261229181033.LWmfbNNw-lkp@intel.com/

All warnings (new ones prefixed by >>):

   drivers/net/ethernet/mediatek/mtk_eth_dbg.c:435:18: warning: variable 'mac' set but not used [-Wunused-but-set-variable]
     435 |         struct mtk_mac *mac = 0;
         |                         ^
   drivers/net/ethernet/mediatek/mtk_eth_dbg.c:1810:6: warning: variable 'ret' set but not used [-Wunused-but-set-variable]
    1810 |         int ret;
         |             ^
   drivers/net/ethernet/mediatek/mtk_eth_dbg.c:1903:6: warning: variable 'score' set but not used [-Wunused-but-set-variable]
    1903 |         u32 score = 0, ipv4 = 0;
         |             ^
>> drivers/net/ethernet/mediatek/mtk_eth_dbg.c:43:12: warning: variable 'dbg_show_level' set but not used [-Wunused-but-set-global]
      43 | static u32 dbg_show_level;
         |            ^
   4 warnings generated.


vim +/dbg_show_level +43 drivers/net/ethernet/mediatek/mtk_eth_dbg.c

    32	
    33	static u32 hw_lro_agg_num_cnt[MTK_MAX_RX_RING_NUM][MTK_HW_LRO_MAX_AGG_CNT + 1];
    34	static u32 hw_lro_agg_size_cnt[MTK_MAX_RX_RING_NUM][16];
    35	static u32 hw_lro_tot_agg_cnt[MTK_MAX_RX_RING_NUM];
    36	static u32 hw_lro_tot_flush_cnt[MTK_MAX_RX_RING_NUM];
    37	static u32 hw_lro_agg_flush_cnt[MTK_MAX_RX_RING_NUM];
    38	static u32 hw_lro_age_flush_cnt[MTK_MAX_RX_RING_NUM];
    39	static u32 hw_lro_seq_flush_cnt[MTK_MAX_RX_RING_NUM];
    40	static u32 hw_lro_timestamp_flush_cnt[MTK_MAX_RX_RING_NUM];
    41	static u32 hw_lro_norule_flush_cnt[MTK_MAX_RX_RING_NUM];
    42	u32 mtk_hwlro_stats_ebl;
  > 43	static u32 dbg_show_level;
    44	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
