Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798074953;
	b=DWlQluDgCNiBmjfiNj/UNKz9fRxK53cOU+wUs+pFPIFM+feTJEXGnazaiD/fo4azw/ql
	 G01fWUtWwC+P916EQG3CK2uu6ueWIictoAvOv6WLS9dTC4M1aJDU35XYii/VnBpZ8Qa6V
	 W2JAcVkkJJLbEPfk5mHvl0IoAm3pj8RPs2M5SMRxOIiAE6YlpT84n2QeGDZEUM99KXm41
	 cY15GJCxlj8wndM2ILM+//z4VEEup5gC7VvNPzffNOFWC/tdxJ04pKBNk0vRrI+Je1kYF
	 bCY6DK79oHruFfyMG/r6gFLazm0g7mDea1MDvbAeExKn60bZeWC2pJB1X/PlaFwnMPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798074953;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=X+eaAYOXDSTecZcVEWn9wRQDs9y6yzZrPLHJu4tVy04=;
	b=3/X45a4ydCnT5e+kPEQYCkUa/McFEGhf/0BpLaKif2q1uJlWatCRG/MlyJFzxnRt3d/d
	 a9x/jAQ2iIp72F+bF4pSfRo0sGLaax5cAbYtWrcXJZt8se5+tYY3YVbu/wwkM4P2VgRWZ
	 ECOP9Qmscp5vIjQf5c3BT5lfJJH4Dmm4wT8SXTc4QJMueUF29vk9V2Vc1Qr3QR5CKuOfj
	 ZAOpImuAXt2RKAo4dOkcnwTOu/kWZgku3FstEdAKcCCZYDyETcUdNDRvRFt7azzEkSvjN
	 t8GDK1TVnWKGNyTmdat0vVa9igTOxKThY6WjwHEUxzNmhtw2Nar+CedVJPgThaSPGUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kIJkXVG4;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 044A3606A31F
	for <oe-kbuild-all@lists.linux.dev>; Thu, 24 Dec 2026 01:15:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 044A3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kIJkXVG4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798074953; x=1829610953;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Vxtgn6WSkf9MeAfBh79XnYKeI/iU094Ic7NSmAycSBY=;
  b=kIJkXVG4B5IEqi9ANO85PraGUGdJ1cEB1VPCwrpoSKLOU46JSqcjrP08
   hEcUEHEhKoJj7hdQqiLGN8rn6qobHtBd1Ulo1Y5c9zBmJc9xNpKUrHJgY
   gYITh8ErHRYEY0/9yP+X0LMbTLh5fEXeP0vW66Ty0U8oyCO3JhL91NuQO
   00PBPYcmZ7KAWEESY2qgkJJ6V59O5HpHrBImwyq7Gl+5CAiFGJeogUPGZ
   8AO6BcmtaJZDIoFF/zDlnfRLrzNTa4nTtxY6GSBDM5kmxPyAeE1m8Fbq2
   JDe+jynW/54qOoA/6UcS+EnZVfPkfv+eXYveIBVmxBvtTjrnev4b/yxZU
   g==;
X-CSE-ConnectionGUID: ZKxVmKEnSUOuRu+kuswi9Q==
X-CSE-MsgGUID: uL2SEv9cRQyysoD2V4G1Jg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="1094849"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="1094849"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 17:15:53 -0800
X-CSE-ConnectionGUID: JSbaNLgQSHiMAZ+ycswIXA==
X-CSE-MsgGUID: swXZuPqOR8ekwdGxBoweNg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="19948656"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 23 Dec 2026 17:15:48 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgXQn-000000001cR-2KUn;
	Thu, 24 Dec 2026 01:15:45 +0000
Date: Thu, 24 Dec 2026 02:15:05 +0100
From: kernel test robot <lkp@intel.com>
To: Robert Marko <robimarko@gmail.com>, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
	abelvesa@kernel.org, ilia.lin@kernel.org, rafael@kernel.org,
	viresh.kumar@linaro.org, zhongqiu.han@oss.qualcomm.com,
	ulfh@kernel.org, lgirdwood@gmail.com, broonie@kernel.org,
	devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org
Cc: oe-kbuild-all@lists.linux.dev, Robert Marko <robimarko@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>,
	Konrad Dybcio <konrad.dybcio@linaro.org>,
	Julius Bairaktaris <julius@bairaktaris.de>
Subject: Re: [PATCH v2 2/6] pmdomain: qcom: add CPRv4 power domain driver for
 IPQ8074
Message-ID: <20261224021409.soxEvoX7-lkp@intel.com>
References: <20261222191825.1086039-3-robimarko@gmail.com>
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222191825.1086039-3-robimarko@gmail.com>

Hi Robert,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 742bc5bf1c12d4ca86de3d45fc3347781332dd54]

url:    https://github.com/intel-lab-lkp/linux/commits/Robert-Marko/dt-bindings-power-document-Qualcomm-CPRv4/20261222-201704
base:   742bc5bf1c12d4ca86de3d45fc3347781332dd54
patch link:    https://lore.kernel.org/r/20261222191825.1086039-3-robimarko%40gmail.com
patch subject: [PATCH v2 2/6] pmdomain: qcom: add CPRv4 power domain driver for IPQ8074
config: loongarch-allyesconfig (https://download.01.org/0day-ci/archive/20261224/20261224021409.soxEvoX7-lkp@intel.com/config)
compiler: clang version 18.1.8 (https://github.com/llvm/llvm-project 3b5b5c1ec4a3095ab096dd780e84d7ab81f3d7ff)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224021409.soxEvoX7-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261224021409.soxEvoX7-lkp@intel.com/

All warnings (new ones prefixed by >>):

   drivers/pmdomain/qcom/cpr4.c:1362:6: warning: variable 'ring_osc_mask' set but not used [-Wunused-but-set-variable]
    1362 |         u32 ring_osc_mask = CPR4_RO_MASK, min_quotient = U32_MAX;
         |             ^
>> drivers/pmdomain/qcom/cpr4.c:1566:25: warning: result of comparison of constant 4294966784 with expression of type 'const u8' (aka 'const unsigned char') is always false [-Wtautological-constant-out-of-range-compare]
    1566 |             desc->count_repeat > CPR4_CPR_CTL_COUNT_REPEAT_MASK)
         |             ~~~~~~~~~~~~~~~~~~ ^ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/pmdomain/qcom/cpr4.c:1563:27: warning: result of comparison of constant 7936 with expression of type 'const u8' (aka 'const unsigned char') is always false [-Wtautological-constant-out-of-range-compare]
    1563 |             desc->down_threshold > CPR4_THRESH_DOWN_THRESH_MASK ||
         |             ~~~~~~~~~~~~~~~~~~~~ ^ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/pmdomain/qcom/cpr4.c:1562:25: warning: result of comparison of constant 253952 with expression of type 'const u8' (aka 'const unsigned char') is always false [-Wtautological-constant-out-of-range-compare]
    1562 |             desc->up_threshold > CPR4_THRESH_UP_THRESH_MASK ||
         |             ~~~~~~~~~~~~~~~~~~ ^ ~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/pmdomain/qcom/cpr4.c:1815:32: warning: result of comparison of constant 4032 with expression of type 'const u8' (aka 'const unsigned char') is always false [-Wtautological-constant-out-of-range-compare]
    1815 |             tdesc->step_quot_init_max > CPR4_CPR_STEP_QUOT_MAX_MASK)
         |             ~~~~~~~~~~~~~~~~~~~~~~~~~ ^ ~~~~~~~~~~~~~~~~~~~~~~~~~~~
   5 warnings generated.


vim +1566 drivers/pmdomain/qcom/cpr4.c

  1535	
  1536	/**
  1537	 * cpr4_init_parameters() - Initialize CPR global parameters
  1538	 * @drv: Main driver structure
  1539	 *
  1540	 * Initial "integrity" checks and setup for the thread-independent parameters.
  1541	 *
  1542	 * Return: Zero for success, negative number on error
  1543	 */
  1544	static int cpr4_init_parameters(struct cpr_drv *drv)
  1545	{
  1546		const struct cpr_desc *desc = drv->desc;
  1547		struct clk *clk;
  1548	
  1549		clk = devm_clk_get(drv->dev, NULL);
  1550		if (IS_ERR(clk)) {
  1551			dev_err(drv->dev, "Couldn't get the reference clock: %ld\n", PTR_ERR(clk));
  1552			return PTR_ERR(clk);
  1553		}
  1554	
  1555		drv->ref_clk_khz = clk_get_rate(clk);
  1556		do_div(drv->ref_clk_khz, 1000);
  1557	
  1558		devm_clk_put(drv->dev, clk);
  1559	
  1560		if (desc->timer_cons_up > CPR4_THRESH_CONS_UP_MASK ||
  1561		    desc->timer_cons_down > CPR4_THRESH_CONS_DOWN_MASK ||
  1562		    desc->up_threshold > CPR4_THRESH_UP_THRESH_MASK ||
  1563		    desc->down_threshold > CPR4_THRESH_DOWN_THRESH_MASK ||
  1564		    desc->idle_clocks > CPR4_CPR_CTL_IDLE_CLOCKS_MASK ||
  1565		    desc->count_mode > CPR4_CPR_CTL_COUNT_MODE_MASK ||
> 1566		    desc->count_repeat > CPR4_CPR_CTL_COUNT_REPEAT_MASK)
  1567			return -EINVAL;
  1568	
  1569		dev_dbg(drv->dev, "up threshold = %u, down threshold = %u\n",
  1570			desc->up_threshold, desc->down_threshold);
  1571	
  1572		return 0;
  1573	}
  1574	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
