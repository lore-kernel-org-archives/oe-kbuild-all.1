Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798582449;
	b=S2jrid/Cea1UGWD5AIMschYBgMRm+hexzOAKn35LTgk8UaKqpu6ZeruWfSDR2v51viuy
	 UvMUy3VOszx/BoWa+Lo2BdTx+CZOjAiEAryLvLK964JZcrzE6sy2ZEP440BZaV3z6/Nx2
	 BJKHSTLBvWH5J6Sez9x2fGGx/7pnH7zJ8MjQM8VyGIpza+lllNx/gsAMuUFLD0l7MaKvr
	 d+ldW+4uF65rDG2b6k2+0nwcC1io0g0Mr13WuYR8DEWjqNaXR/6nzdbmtYtVlD9P+jNAs
	 03SxYZ9wHBMmy+QaPa4LlIVYe7LclQ0Q1wVmh98Wfa1NJLnJ7dEjrHbZ8BlZSM7yVww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798582449;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=iRxepPPekQkbGGoK04E2AHrorzZCagHY2qbQHuz4KbQ=;
	b=HUcfNRP7EA+idyM12er4TPcpfoooYj9PAwFjCfFPb592tGb/Zw7Fl260c+BP8skiEnd6
	 tz/wgjFeGzfG7ZMeydc8xcHyMlQuXeHeHkT1pzKVAPKYPZ28FwG7a3JfCv6mG0hcmWufZ
	 2l2IRT5ZTTrUMZD5kX7p3Yvwtcy2+Oug7/RdJ5t7rv3+ZG6RsW6FBa1Nu6ViGGM5VQlEc
	 1XVD+eKylEOQxRlO/EYPV7cWTVjjbvO3JLDT212CyN30iAkMMquY2nKoGCRZFxmTtDh+R
	 YWg3Ydk8hqg/3zIpbTNG2PQ8nCHbi05zny1eC9id6EvCx04Gv+AOAPFjWQMtydM5J1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NOtEda6i;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 332F5606A335
	for <oe-kbuild-all@lists.linux.dev>; Tue, 29 Dec 2026 22:14:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 332F5606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NOtEda6i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798582449; x=1830118449;
  h=date:from:to:cc:subject:message-id;
  bh=iRxepPPekQkbGGoK04E2AHrorzZCagHY2qbQHuz4KbQ=;
  b=NOtEda6is2r/lothT7YXED4RK8O7A4na408Ryf1UXaxjmetCQnL21QNH
   Fp8s8lXwvCQpL70bSnj+TyKNyFsPKxEyqof6qrSHn2E+tcgGSMypGtGxM
   AlSTKz8PxAbidx/D7+d+SxyE57RUhAS3wZHHGRbcMCgXCO/yULtn9BMDd
   mD9am/Ut+vR0bFJhndAN2MqDUElNVkg8nG30csMkueDVuQPh9WoOy+n2S
   Otx738jo0+1s99Xuhej8a21tijP+Mnb88P45OIMOOMY6ziXZ1s6vVV+W0
   fZtIJQmFa/RK4a3qoM6HoxXHoJkRVOo6UYxdbCNtERMWydmEvJX3UDwmH
   w==;
X-CSE-ConnectionGUID: W9py1rD3Tbqpq5KfPl3JAA==
X-CSE-MsgGUID: tZXJVpE9QfCTiHLC7v9XgA==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7515464"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7515464"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 14:14:08 -0800
X-CSE-ConnectionGUID: t6lfxPedS3GGVfc0fgJ9VA==
X-CSE-MsgGUID: Ci+gsCDXQ8aPPXJDOWPwng==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="17358847"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 29 Dec 2026 14:14:07 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xifSH-000000004MZ-2aSP;
	Tue, 29 Dec 2026 22:14:05 +0000
Date: Tue, 29 Dec 2026 23:13:49 +0100
From: kernel test robot <lkp@intel.com>
To: steven@liquorix.net
Cc: oe-kbuild-all@lists.linux.dev
Subject: [zen:7.4/bbr3 1/2] tcp_bbr3.c:undefined reference to
 `__udivdi3'
Message-ID: <20261229230551.e33hZddH-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/zen-kernel/zen-kernel 7.4/bbr3
head:   0451bf49c4988fadfcb90b16b71e1fa5c6bb9a48
commit: 10fbba8dbfc5d8663fcac470093c7062b55ffcc5 [1/2] tcp/bbr3: add BBRv3 congestion control
config: sh-allyesconfig (https://download.01.org/0day-ci/archive/20261229/20261229230551.e33hZddH-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261229/20261229230551.e33hZddH-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261229230551.e33hZddH-lkp@intel.com/

All errors (new ones prefixed by >>):

   sh4-linux-ld: drivers/media/i2c/tc358746.o: in function `tc358746_probe':
   tc358746.c:(.text+0x1d2c): undefined reference to `devm_clk_hw_register'
   sh4-linux-ld: tc358746.c:(.text+0x1d38): undefined reference to `devm_of_clk_add_hw_provider'
   sh4-linux-ld: tc358746.c:(.text+0x1d3c): undefined reference to `of_clk_hw_simple_get'
   sh4-linux-ld: net/ipv4/tcp_bbr3.o: in function `bbr_packets_in_net_at_edt':
>> tcp_bbr3.c:(.text+0x9b0): undefined reference to `__udivdi3'
   sh4-linux-ld: net/ipv4/tcp_bbr3.o: in function `bbr_quantization_budget':
   tcp_bbr3.c:(.text+0xfe4): undefined reference to `__udivdi3'
   sh4-linux-ld: net/ipv4/tcp_bbr3.o: in function `bbr_tso_segs':
   tcp_bbr3.c:(.text+0x10cc): undefined reference to `__udivdi3'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
