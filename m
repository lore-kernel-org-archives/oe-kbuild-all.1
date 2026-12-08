Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735778;
	b=M6Cu0Kr4INRnPrQPo16zAc0inyyeDtFzMMQp4lNjEltxbsKwJ/x31QWtTMTFWYkLg6Z6
	 za0Czn4I6/zWdt7P6wrYN2YO02Ug7HRxzV1USYFuASpoV/xdfsxXGU/vPmYljDhgB7iUt
	 gaJ/EKED7vjED0reX4Qu1+Gd5gYN4Rt4YIvA6IGSpdBHNy8wxC9RSuY8etqzA2u12BTmE
	 PPwfNvmVxdoCCIQ+LZAmGnPK+WxDzAXUL2BaZqutOId3kQ7Ookl835M38s391OZkBGlVH
	 dY/gl4GlcdVrpJ4ZLxrDwAq2GerryOwheyQ99CO0pWPBSBeytRPtA2yCTxlrTe3KUdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735778;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=uXn5XUZn/8wQBZMUln0insADJjG4V97wGae22CqqTJ4=;
	b=lFlvVRqzLkMhjWfFvF1n8ZQsJ01LLNKMF+e1IwbeQGQu1PIJ5gJcFA1UJr9Po3RoZlVL
	 E/12FUi4h8An3N3xre7dwbG2BkInXquk7nRqchZBTKezrOG8dNWLotFQknZt92aiq+8nO
	 YDDy9v0zaJxXkTiJ/8OKnJS1G/6NB5R92kmEo50O0OPv81ZKq32V77IjALhvlGRZTQkKe
	 XUcNOEOLVvS/go/nWs9aqhX3rOWHFEwKU+rrMxRRSSAj/uFQk7+33rmc4oJ8g9zW9pcfh
	 EV4HB9LhwglIbdD6Eha4/+HC1EixfzDCtrhBnpgHYvlkHgpXiO+TwgCdN2EQNx3epdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KHdN0LPq;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 415EB606A31D
	for <oe-kbuild-all@lists.linux.dev>; Tue,  8 Dec 2026 13:16:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 415EB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KHdN0LPq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796735779; x=1828271779;
  h=date:from:to:cc:subject:message-id;
  bh=uXn5XUZn/8wQBZMUln0insADJjG4V97wGae22CqqTJ4=;
  b=KHdN0LPqwdGtB/plU3tVpQXGkDXbxfNLjuUpHVMBrJcpIxJRBRgaI1GB
   4ZMgs6TEsoTiyhi8phY/VRPrH+RqC4whNZBw8Za0ASn7NCPBqDXZteL2L
   zn7BYHBMTnMT4repmVdzuvlriM6mXgtBDnnc1TW30cObLeFJapAztzUng
   MfxwFGCqiUznTggzAFbTmRvbORKmplxkUWUK8iDza0OljRqPAxe6U4zCH
   TyudHpxObHcc+KU3CTNw2i0W6agba5FxKI5rGMNtruPtB4RV8XTA9mMVP
   yijDqUH4iaxdclqtL0kYc1lXUWzzzM2mscncZtviIwjCMPzZP2qbdvzHM
   A==;
X-CSE-ConnectionGUID: 8QKIIbvRRce2ChDHzpAobA==
X-CSE-MsgGUID: ehM3AE40Q8izPMPgzeQYTQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5755333"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5755333"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 05:16:18 -0800
X-CSE-ConnectionGUID: r14GmThnRsStsiR2jwKQIQ==
X-CSE-MsgGUID: gGoWOnF6RhG6QrR+L1FVrA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="16945840"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 08 Dec 2026 05:16:16 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xav3F-0000000002B-3b1U;
	Tue, 08 Dec 2026 13:16:13 +0000
Date: Tue, 08 Dec 2026 14:15:29 +0100
From: kernel test robot <lkp@intel.com>
To: cros-kernel-buildreports@googlegroups.com
Cc: oe-kbuild-all@lists.linux.dev
Subject: [android-common:android16-6.12-p3s 1/1]
 sound/soc/codecs/nau8325.c:425 nau8325_clksrc_choose() warn: inconsistent
 indenting
Message-ID: <20261208140759.Y9hqP82o-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

Hi Jaroslav,

First bad commit (maybe != root cause):

tree:   https://android.googlesource.com/kernel/common android16-6.12-p3s
head:   d506e31e760efe8780e50fb15095bee6ab28df0e
commit: ceb8ee5ed4507c9de966b4ce8c76450c0051230a [1/1] ASoC: nau8325: add missing build config
config: x86_64-randconfig-2200-20261208 (https://download.01.org/0day-ci/archive/20261208/20261208140759.Y9hqP82o-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261208140759.Y9hqP82o-lkp@intel.com/

smatch warnings:
sound/soc/codecs/nau8325.c:425 nau8325_clksrc_choose() warn: inconsistent indenting

vim +425 sound/soc/codecs/nau8325.c

c0a3873b9938bf Seven Lee 2024-03-27  384  
c0a3873b9938bf Seven Lee 2024-03-27  385  static int nau8325_clksrc_choose(struct nau8325 *nau8325,
c0a3873b9938bf Seven Lee 2024-03-27  386  				 const struct nau8325_srate_attr **srate_table,
c0a3873b9938bf Seven Lee 2024-03-27  387  				 int *n1_sel, int *mult_sel, int *n2_sel)
c0a3873b9938bf Seven Lee 2024-03-27  388  {
c0a3873b9938bf Seven Lee 2024-03-27  389  	int i, j, mclk, mclk_max, ratio, ratio_sel, n2_max;
c0a3873b9938bf Seven Lee 2024-03-27  390  
c0a3873b9938bf Seven Lee 2024-03-27  391  	if (!nau8325->mclk || !nau8325->fs)
c0a3873b9938bf Seven Lee 2024-03-27  392  		goto proc_err;
c0a3873b9938bf Seven Lee 2024-03-27  393  
c0a3873b9938bf Seven Lee 2024-03-27  394  	/* select sampling rate and MCLK_SRC */
c0a3873b9938bf Seven Lee 2024-03-27  395  	*srate_table = target_srate_attribute(nau8325->fs);
c0a3873b9938bf Seven Lee 2024-03-27  396  	if (!*srate_table)
c0a3873b9938bf Seven Lee 2024-03-27  397  		goto proc_err;
c0a3873b9938bf Seven Lee 2024-03-27  398  
c0a3873b9938bf Seven Lee 2024-03-27  399  	/* First check clock from MCLK directly, decide N2 for MCLK_SRC.
c0a3873b9938bf Seven Lee 2024-03-27  400  	 * If not good, consider 1/N1 and Multiplier.
c0a3873b9938bf Seven Lee 2024-03-27  401  	 */
c0a3873b9938bf Seven Lee 2024-03-27  402  	ratio = nau8325_clksrc_n2(nau8325, *srate_table, nau8325->mclk, n2_sel);
c0a3873b9938bf Seven Lee 2024-03-27  403  	if (ratio != NAU8325_MCLK_FS_RATIO_NUM) {
c0a3873b9938bf Seven Lee 2024-03-27  404  		*n1_sel = 0;
c0a3873b9938bf Seven Lee 2024-03-27  405  		*mult_sel = CLK_PROC_BYPASS;
c0a3873b9938bf Seven Lee 2024-03-27  406  		*n2_sel = MCLK_SRC;
c0a3873b9938bf Seven Lee 2024-03-27  407  		goto proc_done;
c0a3873b9938bf Seven Lee 2024-03-27  408  	}
c0a3873b9938bf Seven Lee 2024-03-27  409  
c0a3873b9938bf Seven Lee 2024-03-27  410  	/* Get MCLK_SRC through 1/N, Multiplier, and then 1/N2. */
c0a3873b9938bf Seven Lee 2024-03-27  411  	mclk_max = 0;
c0a3873b9938bf Seven Lee 2024-03-27  412  	for (i = 0; i < ARRAY_SIZE(mclk_n1_div); i++) {
c0a3873b9938bf Seven Lee 2024-03-27  413  		for (j = 0; j < ARRAY_SIZE(mclk_n3_mult); j++) {
c0a3873b9938bf Seven Lee 2024-03-27  414  			mclk = nau8325->mclk << mclk_n3_mult[j].param;
c0a3873b9938bf Seven Lee 2024-03-27  415  			mclk = mclk / mclk_n1_div[i].param;
c0a3873b9938bf Seven Lee 2024-03-27  416  			ratio = nau8325_clksrc_n2(nau8325,
c0a3873b9938bf Seven Lee 2024-03-27  417  						  *srate_table, mclk, n2_sel);
c0a3873b9938bf Seven Lee 2024-03-27  418  			if (ratio != NAU8325_MCLK_FS_RATIO_NUM &&
c0a3873b9938bf Seven Lee 2024-03-27  419  			    (mclk_max < mclk || i > *n1_sel)) {
c0a3873b9938bf Seven Lee 2024-03-27  420  				mclk_max = mclk;
c0a3873b9938bf Seven Lee 2024-03-27  421  				n2_max = *n2_sel;
c0a3873b9938bf Seven Lee 2024-03-27  422  				*n1_sel = i;
c0a3873b9938bf Seven Lee 2024-03-27  423  				*mult_sel = j;
c0a3873b9938bf Seven Lee 2024-03-27  424  				ratio_sel = ratio;
c0a3873b9938bf Seven Lee 2024-03-27 @425  					goto proc_done;
c0a3873b9938bf Seven Lee 2024-03-27  426  			}
c0a3873b9938bf Seven Lee 2024-03-27  427  		}
c0a3873b9938bf Seven Lee 2024-03-27  428  	}
c0a3873b9938bf Seven Lee 2024-03-27  429  	if (mclk_max) {
c0a3873b9938bf Seven Lee 2024-03-27  430  		*n2_sel = n2_max;
c0a3873b9938bf Seven Lee 2024-03-27  431  		ratio = ratio_sel;
c0a3873b9938bf Seven Lee 2024-03-27  432  		goto proc_done;
c0a3873b9938bf Seven Lee 2024-03-27  433  	}
c0a3873b9938bf Seven Lee 2024-03-27  434  
c0a3873b9938bf Seven Lee 2024-03-27  435  proc_err:
c0a3873b9938bf Seven Lee 2024-03-27  436  	dev_dbg(nau8325->dev, "The MCLK %d is invalid. It can't get MCLK_SRC of 256/400/500 FS (%d)",
c0a3873b9938bf Seven Lee 2024-03-27  437  		nau8325->mclk, nau8325->fs);
c0a3873b9938bf Seven Lee 2024-03-27  438  	return -EINVAL;
c0a3873b9938bf Seven Lee 2024-03-27  439  proc_done:
c0a3873b9938bf Seven Lee 2024-03-27  440  	dev_dbg(nau8325->dev, "nau8325->fs=%d,range=0x%x, %s, (n1,mu,n2,dmu):(%d,%d,%d), MCLK_SRC=%uHz (%d)",
c0a3873b9938bf Seven Lee 2024-03-27  441  		nau8325->fs, (*srate_table)->range,
c0a3873b9938bf Seven Lee 2024-03-27  442  		(*srate_table)->max ? "MAX" : "MIN",
c0a3873b9938bf Seven Lee 2024-03-27  443  		*n1_sel == CLK_PROC_BYPASS ?
c0a3873b9938bf Seven Lee 2024-03-27  444  		CLK_PROC_BYPASS : mclk_n1_div[*n1_sel].param,
c0a3873b9938bf Seven Lee 2024-03-27  445  		*mult_sel == CLK_PROC_BYPASS ?
c0a3873b9938bf Seven Lee 2024-03-27  446  		CLK_PROC_BYPASS : 1 << mclk_n3_mult[*mult_sel].param,
c0a3873b9938bf Seven Lee 2024-03-27  447  		1 << mclk_n2_div[*n2_sel].param,
c0a3873b9938bf Seven Lee 2024-03-27  448  		(*srate_table)->mclk_src[ratio],
c0a3873b9938bf Seven Lee 2024-03-27  449  		(*srate_table)->mclk_src[ratio] / nau8325->fs);
c0a3873b9938bf Seven Lee 2024-03-27  450  
c0a3873b9938bf Seven Lee 2024-03-27  451  	return 0;
c0a3873b9938bf Seven Lee 2024-03-27  452  }
c0a3873b9938bf Seven Lee 2024-03-27  453  

:::::: The code at line 425 was first introduced by commit
:::::: c0a3873b9938bfaa77bd337cad33266a50a6583f ASoC: nau8325: new driver

:::::: TO: Seven Lee <wtli@nuvoton.com>
:::::: CC: Mark Brown <broonie@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
