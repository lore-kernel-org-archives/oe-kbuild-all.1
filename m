Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290137;
	b=vx2lCYiYucrl579Rq/aNi3Cn4tU5cqeJlP4vcrs4OM3BmbI1WM5TyjLKojmkLcwzaZvu
	 ZWfCQIA4vTx7pVay+7P0iEPxSyKSlO+PJ7HWP9F854MPDE5qhaTz4fkLDVQ25xoU17FuY
	 k+qcMBgYQ5DYFFCzusJuaHkoGtE77pAcGJ5xrHUFyRF9jVE9GH39Zdg28wE+lBLENJHxC
	 ztL07noKpKZOI/mH+F9aAJ+tVTsKPRflCBnzI24WOWts6iNnyeR/KGeQAeWIT6xI8LB7I
	 hnFDxNemZaJKjoTWCxvGJUB5PvFLAtKaWjYPYaDTpMW71gUXHNKtynxmf8TmJ5YS5ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290137;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=IHSpkBtvFu3/dmd/YiYZ72+aVUfqnUOrg847TWVNIBg=;
	b=o7qQGUI8JKa4aigqsWELpB2bIEoUp/YYRm1L5EYM8LrU+Std3PWi5dXzmeaUTP7g5CTo
	 dNOq63owOrunCgJv012N9sl0kXMcT5rbzYCCk1PHt1bfMwbgdbRb15h548h3wxJyYMfS8
	 afXieqWA/OLStNz274dLm7NyRcw7BJD01wIAM5S4Wp3vCIWxvRFbT7l6a2B13zq9Mqv8s
	 TLU83AKThm0PZoqQsAu9AG+hMSWs9eIFc2oT8R3JMNF0v5dlBTet3Qr7Qf8HRR2l/jvbb
	 xIN7DydQBFQiP8m1WwiORJKArkAg/wG4xYObC7tcIjVivbX5KU9clhsXDe3hFUv+dYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="JWArDo/t";
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AA93606A322
	for <oe-kbuild-all@lists.linux.dev>; Thu,  3 Dec 2026 09:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AA93606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JWArDo/t
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796290137; x=1827826137;
  h=date:from:to:cc:subject:message-id;
  bh=IHSpkBtvFu3/dmd/YiYZ72+aVUfqnUOrg847TWVNIBg=;
  b=JWArDo/t7TYE5IqBTUdzFPttd6fac7tq8EWeIQOEhYQjl748KuIwwuY5
   /Lic6U8TIxPzWweXfPjzDxiK4/S6YAtnga+W3r6cHj640lz/cCPhN+e8s
   sGJPGb8foNECFKBfsn4t9kRV2yAijmM9EAV6BjdZLM03Y+x+oMhKp2emi
   DUGmbpQ02eQruG2Bgpc7BABjs0vAEYmZO+6ZwQvD+a8A/9GSCKk0hU01V
   VynvQ3y4CcDRy5KAUpKK0GOSHdrrRlXl9N1NxFy8f2gRJIhiAYx2GJpq8
   H/b5kW+5gonS6Ngvpq2XVSv1LzFu7pHYAC1tuF+rC+voAmpEX837xPRZt
   A==;
X-CSE-ConnectionGUID: o8SGfF6hRbGqXT5SJfVDZQ==
X-CSE-MsgGUID: xXMnV0iGRBybqUghQqhjmg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5150470"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5150470"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 01:28:56 -0800
X-CSE-ConnectionGUID: TrfxRM1fSzKpmIgVqsZVGg==
X-CSE-MsgGUID: RI0e34L0Qi6oi+SLyL3kOg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13975499"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 03 Dec 2026 01:28:54 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ37T-000000003eg-1xe7;
	Thu, 03 Dec 2026 09:28:51 +0000
Date: Thu, 03 Dec 2026 10:28:37 +0100
From: kernel test robot <lkp@intel.com>
To: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Abel Vesa <abel.vesa@linaro.org>, Daniel Baluta <daniel.baluta@nxp.com>,
 Peng Fan <peng.fan@nxp.com>
Subject: drivers/clk/imx/clk-imx8ulp-sim-lpav.c:41:9: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261203102216.YGyQAOCd-lkp@intel.com>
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
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: fdc1dc7dd53b95805d3943ed36785c1ec812915e clk: imx: add driver for imx8ulp's sim lpav
date:   1 year, 1 month ago
config: nios2-randconfig-r2309-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203102216.YGyQAOCd-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 9.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203102216.YGyQAOCd-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: fdc1dc7dd53b ("clk: imx: add driver for imx8ulp's sim lpav")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203102216.YGyQAOCd-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/clk/imx/clk-imx8ulp-sim-lpav.c:41:9: sparse: sparse: Initializer entry defined twice
   drivers/clk/imx/clk-imx8ulp-sim-lpav.c:41:9: sparse:   also defined here
   drivers/clk/imx/clk-imx8ulp-sim-lpav.c:42:9: sparse: sparse: Initializer entry defined twice
   drivers/clk/imx/clk-imx8ulp-sim-lpav.c:42:9: sparse:   also defined here
   drivers/clk/imx/clk-imx8ulp-sim-lpav.c:43:9: sparse: sparse: Initializer entry defined twice
   drivers/clk/imx/clk-imx8ulp-sim-lpav.c:43:9: sparse:   also defined here
   drivers/clk/imx/clk-imx8ulp-sim-lpav.c:140:9: sparse: sparse: Initializer entry defined twice
   drivers/clk/imx/clk-imx8ulp-sim-lpav.c:141:9: sparse:   also defined here

vim +41 drivers/clk/imx/clk-imx8ulp-sim-lpav.c

    39	
    40	static struct clk_imx8ulp_sim_lpav_gate gates[] = {
  > 41		IMX8ULP_HIFI_CLK_GATE("hifi_core", CORE, "core", 17),
    42		IMX8ULP_HIFI_CLK_GATE("hifi_pbclk", PBCLK, "bus", 18),
    43		IMX8ULP_HIFI_CLK_GATE("hifi_plat", PLAT, "plat", 19)
    44	};
    45	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
