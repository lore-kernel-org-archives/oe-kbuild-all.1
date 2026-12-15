Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353278;
	b=At+OYph1yEuemTuKNz51oN6wn3rZm0kRwiErPbQuh6Azxv31j0bTltpIC3K8UBdSJV+l
	 qto8juYEm+7Bt7DlnbI9/zxE23dsHAG0wbgEOsrHLoxOZePk2mFZw13MV5XABPLm9gOHo
	 5ZEGjF2Tq50G38f/gAxvJcrFh4YiaDJAVzqQhF66MF3tf2oblis6B/Wdjn4ZHI/BhrqRf
	 k4dSVGjZU1/+32otiQm+J5ExmgtyNIeAXea0Q0vsTtjgDxitpZR8GiO7FUBN0AUkSNlcd
	 1eSt2eFQcb3FZ6FojnsDF+/gz/wz9eu0C4bpFYy4hxltp1UXAZW1K2kWAul7j1C2/Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353278;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=FxsLEN0TmnAIITNbj5yvVotY/kkeUEuP1erdqnWysBo=;
	b=PWSeD6jIEa/+JE8O8cs8NN0F3gEopUX0DDKN3frvyxjaHEFi7i0Gpg3AdufYzPgH43Vy
	 uulg4Qu3UIpwy/BDZyvqL78cA01siVzGfYImbP3wuKDCh8MGPfmn17In6eXIxAWUoJOuQ
	 SgzAVh3Vkm+jJ+ositmEyYXLH7amEFPo8ax3eEujXc8zJ/5lckhWWv/O1nIfp7yM1aiTC
	 p+5BdwQVPwcNuk/HXjwGdJqiO2/hWn/P0PiZ2w2PmCNwZD3+Z7A/uWHk34jCm8TA+msGh
	 C3AHDpSHvqYUZrLhxYnXqr3cBRraanEyAZ289BQfsESS+ExXdpNQUT4IpADHg6KubDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Wmn+vANV;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 196F7606A326
	for <oe-kbuild-all@lists.linux.dev>; Tue, 15 Dec 2026 16:47:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 196F7606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Wmn+vANV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797353278; x=1828889278;
  h=date:from:to:cc:subject:message-id;
  bh=FxsLEN0TmnAIITNbj5yvVotY/kkeUEuP1erdqnWysBo=;
  b=Wmn+vANVHPdD8WK54Q35KpOlzfnFxJRNutn+CXMgv2imtIHbHIv+IWo/
   25QvRSgEnIiIpSFRuY/QDhABBtPrP5ZODZaiYEeJ9zmJ8Kb2ibNVQ/hHG
   ZkYiJxgQIfqbFoFUKqZmewX+Q3tE1ccrGkbBBM8hV/EWE0MTCgob2AW+X
   Vp1H1wW3Gv7bPmro0GyjMq03x07cHVw/bSrT/lL08azz3ox99FtIZfsnP
   btcBDnbozsa/ehID0ZouiPoZcG/wq4g6AiKJh9A201wneCYcCol5/CP74
   wU/jkRdz9rpcPPr0HuXOPXCennNHgw9poUh8O/6lNDGF43nt8sNejYgpN
   Q==;
X-CSE-ConnectionGUID: GurI7i4TTW+P+h3u/TMo0w==
X-CSE-MsgGUID: rsOMi5rlSOeiUdsbNhD3kg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6296324"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6296324"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 08:47:57 -0800
X-CSE-ConnectionGUID: 5HmQ4GiDTeWi7QClc1qItg==
X-CSE-MsgGUID: 31226dYMRoKr4+gsNWRmcA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17281853"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 15 Dec 2026 08:47:56 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdVgw-000000003Ll-06BB;
	Tue, 15 Dec 2026 16:47:54 +0000
Date: Tue, 15 Dec 2026 17:47:35 +0100
From: kernel test robot <lkp@intel.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [krzk-github:b4/drm-msm-hdmi-eliza 10/16]
 drivers/gpu/drm/msm/hdmi/hdmi_phy_eliza.c:163:1-7: WARNING: do_div() does a
 64-by-32 division, please consider using div64_s64 instead.
Message-ID: <20261215173736.PfY7JA1m-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/krzk/linux b4/drm-msm-hdmi-eliza
head:   c76ef14b765fad7e97f0c0367ffa6568c452d4a6
commit: 84b3ab4127ca186fd8fd02c4b848cf0a8ec052c6 [10/16] drm/msm/hdmi_phy_eliza: Add support for Synopsys-based HDMI phy on Eliza
config: arm-randconfig-r2111-20261215 (https://download.01.org/0day-ci/archive/20261215/20261215173736.PfY7JA1m-lkp@intel.com/config)
compiler: clang version 20.1.8 (https://github.com/llvm/llvm-project 87f0227cb60147a26a1eeb4fb06e3b505e9c7261)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261215173736.PfY7JA1m-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/msm/hdmi/hdmi_phy_eliza.c:163:1-7: WARNING: do_div() does a 64-by-32 division, please consider using div64_s64 instead.

vim +163 drivers/gpu/drm/msm/hdmi/hdmi_phy_eliza.c

   111	
   112	static int hdmi_eliza_pll_calculator(struct hdmi_pll_eliza *pll,
   113					     unsigned long rate,
   114					     unsigned long parent_rate,
   115					     struct hdmi_eliza_phy_pll_reg_cfg *cfg)
   116	{
   117		const s64 bit_rate_multiplier = 1000;
   118		const s64 bit_rate_divider = 1000;
   119		const s64 cp_int_param[3] = {4524, -679588, 30860643};
   120		const s64 cp_prop_param[3] = {8023, -1160252, 51717042};
   121		const u64 gmult = 1e4;
   122		s64 expon, base_rate, bit_rate;
   123		s64 ref_clk_int, ref_clk_div;
   124		u64 aux0, aux1, aux2, vco_freq;
   125		u64 utemp, utemp2, multiplier, f_rx_vco;
   126		s64 stemp, stemp2, stemp3;
   127		s32 choice1, ref_ana_mpll_div;
   128		u32 precision3 = 1e3;
   129		u32 precision6 = 1e6;
   130	
   131		if (rate > HDMI_PLL_HIGH_FREQ)
   132			cfg->clk_pat = 1;
   133		else
   134			cfg->clk_pat = 0;
   135	
   136		/*
   137		 * base_rate = clock_khz  * bit_rate_multiplier / 1000
   138		 * Division by 1000, nullifies the conversion from KHz to Hz.
   139		 */
   140		base_rate = rate / 1000 * gmult;
   141	
   142		/* bit_rate = clock_khz * bit_rate_multiplier/bit_rate_divider. */
   143		utemp = DIV_ROUND_UP_ULL(bit_rate_multiplier, bit_rate_divider);
   144	
   145		bit_rate = base_rate * utemp;
   146	
   147		/*
   148		 * REF_CLK_HZ: 38.4 MHz
   149		 * min_ref_clk: 50
   150		 * choice1 = floor(log2(REF_CLK_HZ/min_ref_clk))
   151		 * choice1 = floor(-0.38)
   152		 */
   153		choice1 = -1;
   154		ref_ana_mpll_div = max_t(s32, choice1, 0);
   155	
   156		/* ref_clk_div = 2**ref_ana_mpll_div; */
   157		ref_clk_div = 1UL << ref_ana_mpll_div;
   158		ref_clk_int = DIV_ROUND_UP(REF_CLK_HZ, ref_clk_div);
   159	
   160		/* expon = floor(log2(4.999999e9/base_rate)) */
   161		utemp = 4.999999e9;
   162	
 > 163		do_div(utemp, base_rate);
   164		expon = fls64(utemp) - 1;
   165		if (expon >= 0)
   166			vco_freq = base_rate * (1UL << expon);
   167		else
   168			vco_freq = base_rate >> 1;
   169	
   170		/* multiplier = 2*(floor(bit_rate) * 2**expon / ref_clk_int) -16) */
   171		multiplier = DIV_ROUND_UP_ULL(vco_freq, ref_clk_int);
   172		multiplier = 2 * (multiplier - 16 - 1);
   173		cfg->multiplier = multiplier;
   174	
   175		/* f_rx_vco = bit_rate * 2**floor(log2(6e9/bit_rate)); */
   176		utemp = 6e9;
   177		f_rx_vco = DIV_ROUND_UP_ULL(utemp, bit_rate);
   178		f_rx_vco = ilog2(f_rx_vco);
   179		f_rx_vco = bit_rate * (1UL << f_rx_vco);
   180	
   181		utemp = 4e9;
   182		if (f_rx_vco < utemp)
   183			f_rx_vco *= 2;
   184	
   185		utemp = 5e9;
   186		if (f_rx_vco > utemp)
   187			cfg->rxvcosel = 4;
   188		else
   189			cfg->rxvcosel = 3;
   190	
   191		/*
   192		 * aux0 = (bit_rate * 2**expon / ref_clk_int - (multiplier/2 + 16);
   193		 * aux0 = aux0 * 2** 16;
   194		 */
   195		if (expon >= 0)
   196			utemp = bit_rate * (1UL << expon);
   197		else
   198			utemp = bit_rate >> 1;
   199	
   200		/*
   201		 * Need to store the floating-point values as they are
   202		 * essential for precise computations; thus, increasing
   203		 * the precision by 10^6.
   204		 */
   205	
   206		utemp *= precision6;
   207		utemp = DIV_ROUND_UP_ULL(utemp, ref_clk_int);
   208		aux0 = utemp - (((multiplier >> 1) + 16)) * precision6;
   209		aux0 *= (1UL << 16);
   210		do_div(aux0, precision6);
   211		cfg->quotient = aux0;
   212	
   213		/* aux1 = ref_clk_int * bit_rate_divider */
   214		aux1 = ref_clk_int * bit_rate_divider;
   215	
   216		/*
   217		 * aux2 = bit_rate * bit_rate_divider * 2**expon;
   218		 * aux2 = aux2 - ((multiplier/2 + 16) * aux1 * 2**16);
   219		 * aux2 = aux2 - aux1 *aux0;
   220		 */
   221	
   222		if (expon >= 0)
   223			aux2 = bit_rate * (1UL << expon);
   224		else
   225			aux2 = bit_rate >> 1;
   226	
   227		aux2 *= bit_rate_divider;
   228		utemp = ((multiplier >> 1) + 16) * aux1;
   229		aux2 = ((aux2 - utemp) * (1UL << 16)) - (cfg->quotient * aux1);
   230	
   231		if (aux2 == 0) {
   232			cfg->remainder = 0;
   233			cfg->denominator = 1;
   234		} else {
   235			cfg->remainder = DIV_ROUND_UP_ULL(aux2, gcd(aux1, aux2));
   236			cfg->denominator = DIV_ROUND_UP_ULL(aux1, gcd(aux1, aux2));
   237		}
   238	
   239		/* tx_clk_div = log2(round(vco_freq/base_rate) * 2) */
   240		utemp = DIV_ROUND_UP_ULL(vco_freq, base_rate);
   241		cfg->tx_clk_div = ilog2(utemp * 2);
   242	
   243		/*
   244		 * FIXME: For rate 198000000, LUT has vco_freq 2 but calculator gives 3
   245		 * FIXME: For rate 198000000 and many others, LUT has cp_prop_holder 11,
   246		 * but calculator gives 12
   247		 */
   248		utemp = 3.389e9;
   249		utemp2 = 5e9;
   250		if (vco_freq <= utemp) {
   251			cfg->vco_freq = 2;
   252		} else if (vco_freq < utemp2) {
   253			cfg->vco_freq = 3;
   254		} else {
   255			DRM_DEV_ERROR(pll->dev, "bit_rate and vco_freq combination not supported: %llu",
   256				      vco_freq);
   257			return -EINVAL;
   258		}
   259	
   260		/* stemp = (REF_CLK_MHZ/2**ref_ana_mpll_div) */
   261		stemp = (REF_CLK_HZ / 1000000) * precision3;
   262		stemp = DIV_ROUND_CLOSEST(stemp, 1UL << ref_ana_mpll_div);
   263	
   264		/* stemp2 = cp_int_param[0] * stemp**2; */
   265		stemp2 = stemp * stemp * cp_int_param[0];
   266		stemp2 = DIV_ROUND_CLOSEST_ULL(stemp2, precision6);
   267	
   268		/* stemp3 = cp_int_param[1] * stemp; */
   269		stemp3 = DIV_ROUND_DOWN_ULL(stemp * cp_int_param[1], precision3);
   270	
   271		/*
   272		 * cp_int_holder = floor(cp_int_param[0]*(stemp)**2
   273		 *                      + cp_int_param[1] * stemp
   274		 *                      + cp_int_param[2])
   275		 */
   276		stemp3 += cp_int_param[2];
   277		stemp3 += stemp2;
   278	
   279		cfg->cp_int_holder = DIV_ROUND_CLOSEST_ULL(stemp3, precision6);
   280	
   281		/* stemp2 = cp_prop_param[0] * stemp**2; */
   282		stemp2 = stemp * stemp * cp_prop_param[0];
   283		stemp2 = DIV_ROUND_CLOSEST_ULL(stemp2, precision6);
   284	
   285		/* stemp3 = cp_prop_param[1] * stemp; */
   286		stemp3 = DIV_ROUND_DOWN_ULL(stemp * cp_prop_param[1], precision3);
   287	
   288		/*
   289		 * cp_int_holder = floor(cp_prop_param[0]*(stemp)**2
   290		 *                      + cp_prop_param[1] * stemp
   291		 *                      + cp_prop_param[2])
   292		 */
   293		stemp3 += stemp2 + cp_prop_param[2];
   294	
   295		cfg->cp_prop_holder = DIV_ROUND_CLOSEST_ULL(stemp3, precision6) - 1;
   296	
   297		return 0;
   298	}
   299	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
