Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417526;
	b=aZWqcIEqkLMHidTkKt04ssU/r3yOwgosn3Sa+lyYYQH1IF9aaOr7bX4l9CLB7m8cNfMG
	 yFZ50pdcBFJx3WFnD84LfCelRKyUTsdcJV0GQdTP5TytC1hBake85sjs9pO+P8LHE4dOC
	 b0KH6A1YiJiDnX+awIaHa++gv4ZNZrQS8U16t4OoxlvSumymc0p4X6qYnJCAEPjlmDYCg
	 u9MT+kppVlSvGwA3zu/2CVtsGc8JpzbaXa6MhyBLlSSyBiHqh7lzUflsgo2HLF9AypVYj
	 bTecUKhok8IYLUPVg4Cwo06ealB6YWiuu5AdhiIHXIXd7yydOI8WlHqO1KAvG9l5VTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417526;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=1zY+PNALRvFg9oO/VXlyVEfmPyjBy8n3WEAFLTecy2E=;
	b=sSanUB86jef1HhT0M7IwjP41Uv0IPP5wYMN93Fa4++DIiIlL9uXjYGCxQz8Bn4g1Bajq
	 FI2908YB5+nCAri/aTCgE3o+LGTiPpnGY1kT8PW0CHnlr4UTEnsJ4W+6kQVm3LD2NZs4W
	 J0ne6xgO2s3hGF8ppxvYv2Jv2NC/Ic2idhf+aRE87gdY+R7+mA5jC0QM7NC0oDk/ATlXH
	 RQUyeCSl64JSo89KytPKcAMvtDWO45i+6jqSln1W2wbQzpw/yDg06iZTr11XRF0nQ1/4n
	 7M5EBe/8LgSWxXYCPePTIWSsxD0awupCU3GAkVPgmVCetLmdSOWujy0QSDxQnjnX/Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nsp9S5In;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD61E606A322
	for <oe-kbuild-all@lists.linux.dev>; Wed, 16 Dec 2026 10:38:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD61E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nsp9S5In
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797417526; x=1828953526;
  h=date:from:to:cc:subject:message-id;
  bh=1zY+PNALRvFg9oO/VXlyVEfmPyjBy8n3WEAFLTecy2E=;
  b=nsp9S5In4JpkIevO1MG+uOtR7ZvFJ696Q3s268LUxwzIOsnJPMvIF+nx
   Lire8FneeaW522RNVGsua9ZfOaPgTS6QX4eWYQjkqIZV6QZAG41/Z3TYf
   1/XX0NuuZf7RNVKQ9BLEtHaU9Yqi1GhOHEvQZNXqRAWg70VfzO1SBeOhH
   NHvQRA/Vxa6YjB1zekOlaopdUurAfGvvPOXPMvD2BV8PYJgR8vxtKUln1
   pdgpmCnk1oSR6KZDwVK42yLBiM9RO9jnJ/y8yVmkwngLJUj1lBnTFuqxe
   isukqilVZhCm5NhRp3asDqyf8oV+ZqiKt/hAZlLUx3q4Wcb/ImI35M28L
   Q==;
X-CSE-ConnectionGUID: Mn1UlbEZS66W8ck1ZZN0cQ==
X-CSE-MsgGUID: 9CBPi+x/R3Gqf5znzzHJCQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6444631"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6444631"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 02:38:43 -0800
X-CSE-ConnectionGUID: NAYoUwIYS1az71Zqcd1yNA==
X-CSE-MsgGUID: HcSKmOnNRJS1dVYynP+P/Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17521315"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 16 Dec 2026 02:38:42 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdmP9-000000003er-2kuo;
	Wed, 16 Dec 2026 10:38:39 +0000
Date: Wed, 16 Dec 2026 11:38:28 +0100
From: kernel test robot <lkp@intel.com>
To: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [morimoto:sound-cleanup-2026-12-16-2 161/288]
 sound/soc/codecs/nau8810.c:628:22: error: dereferencing pointer to incomplete
 type 'struct snd_soc_component'
Message-ID: <20261216113019.n8XR0kMI-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/morimoto/linux sound-cleanup-2026-12-16-2
head:   c97cbcd0278895db76de46684cfd2dffd15ec506
commit: fb11cb1ed1fbf04b5f0c25204048b0922378ba2b [161/288] ASoC: soc-component: capsuling Component
config: sparc64-randconfig-2001-20261216 (https://download.01.org/0day-ci/archive/20261216/20261216113019.n8XR0kMI-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216113019.n8XR0kMI-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216113019.n8XR0kMI-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from include/linux/device.h:15,
                    from include/linux/acpi.h:15,
                    from include/linux/i2c.h:13,
                    from sound/soc/codecs/nau8810.c:19:
   sound/soc/codecs/nau8810.c: In function 'nau8810_set_sysclk':
>> sound/soc/codecs/nau8810.c:628:22: error: dereferencing pointer to incomplete type 'struct snd_soc_component'
        dev_err(component->dev, "Failed to set PLL\n");
                         ^~
   include/linux/dev_printk.h:110:11: note: in definition of macro 'dev_printk_index_wrap'
      _p_func(dev, fmt, ##__VA_ARGS__);   \
              ^~~
   sound/soc/codecs/nau8810.c:628:5: note: in expansion of macro 'dev_err'
        dev_err(component->dev, "Failed to set PLL\n");
        ^~~~~~~
--
   In file included from include/linux/device.h:15,
                    from include/linux/acpi.h:15,
                    from include/linux/i2c.h:13,
                    from sound/soc/codecs/wm8962.c:19:
   sound/soc/codecs/wm8962.c: In function 'wm8962_gpio_direction_in':
>> sound/soc/codecs/wm8962.c:3587:20: error: dereferencing pointer to incomplete type 'struct snd_soc_component'
      dev_err(component->dev, "Only GPIO5/GPIO6 can be used as inputs!\n");
                       ^~
   include/linux/dev_printk.h:110:11: note: in definition of macro 'dev_printk_index_wrap'
      _p_func(dev, fmt, ##__VA_ARGS__);   \
              ^~~
   sound/soc/codecs/wm8962.c:3587:3: note: in expansion of macro 'dev_err'
      dev_err(component->dev, "Only GPIO5/GPIO6 can be used as inputs!\n");
      ^~~~~~~


vim +628 sound/soc/codecs/nau8810.c

b6970b48e384a6 John Hsu          2016-08-19  610  
76f1de02af571b Mehmet Fide       2026-12-03  611  static int nau8810_set_sysclk(struct snd_soc_dai *dai,
76f1de02af571b Mehmet Fide       2026-12-03  612  				 int clk_id, unsigned int freq, int dir)
76f1de02af571b Mehmet Fide       2026-12-03  613  {
5be715ca417ad7 Kuninori Morimoto 2026-12-16  614  	struct snd_soc_component *component = snd_soc_dai_to_component(dai);
5be715ca417ad7 Kuninori Morimoto 2026-12-16  615  	struct device *dev = snd_soc_component_to_dev(component);
5be715ca417ad7 Kuninori Morimoto 2026-12-16  616  	struct nau8810 *nau8810 = dev_get_drvdata(dev);
04618f0ed2b169 Mehmet Fide       2026-12-03  617  	unsigned long mclk_freq;
76f1de02af571b Mehmet Fide       2026-12-03  618  
76f1de02af571b Mehmet Fide       2026-12-03  619  	nau8810->clk_id = clk_id;
76f1de02af571b Mehmet Fide       2026-12-03  620  	nau8810->sysclk = freq;
04618f0ed2b169 Mehmet Fide       2026-12-03  621  
04618f0ed2b169 Mehmet Fide       2026-12-03  622  	if (nau8810->mclk) {
04618f0ed2b169 Mehmet Fide       2026-12-03  623  		mclk_freq = clk_get_rate(nau8810->mclk);
04618f0ed2b169 Mehmet Fide       2026-12-03  624  		if (mclk_freq != freq) {
04618f0ed2b169 Mehmet Fide       2026-12-03  625  			int ret = nau8810_set_pll(dai, NAU8810_SCLK_MCLK,
04618f0ed2b169 Mehmet Fide       2026-12-03  626  				NAU8810_SCLK_MCLK, mclk_freq, freq);
04618f0ed2b169 Mehmet Fide       2026-12-03  627  			if (ret) {
04618f0ed2b169 Mehmet Fide       2026-12-03 @628  				dev_err(component->dev, "Failed to set PLL\n");
04618f0ed2b169 Mehmet Fide       2026-12-03  629  				return ret;
04618f0ed2b169 Mehmet Fide       2026-12-03  630  			}
04618f0ed2b169 Mehmet Fide       2026-12-03  631  			nau8810->clk_id = NAU8810_SCLK_PLL;
04618f0ed2b169 Mehmet Fide       2026-12-03  632  		}
04618f0ed2b169 Mehmet Fide       2026-12-03  633  	}
04618f0ed2b169 Mehmet Fide       2026-12-03  634  
76f1de02af571b Mehmet Fide       2026-12-03  635  	dev_dbg(nau8810->dev, "master sysclk %dHz, source %s\n",
04618f0ed2b169 Mehmet Fide       2026-12-03  636  		freq, nau8810->clk_id == NAU8810_SCLK_PLL ? "PLL" : "MCLK");
76f1de02af571b Mehmet Fide       2026-12-03  637  
76f1de02af571b Mehmet Fide       2026-12-03  638  	return 0;
76f1de02af571b Mehmet Fide       2026-12-03  639  }
76f1de02af571b Mehmet Fide       2026-12-03  640  

:::::: The code at line 628 was first introduced by commit
:::::: 04618f0ed2b1692b593f281e54d4714ac89ab459 ASoC: nau8810: add MCLK support

:::::: TO: Mehmet Fide <mehmet.fide@screeningeagle.com>
:::::: CC: Mark Brown <broonie@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
