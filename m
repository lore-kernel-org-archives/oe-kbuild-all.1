Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797125717;
	b=IG848y06jxFWCTUbo33PsnXE4DqFieiJ7iXVB9YkjrdUezd1cP2TCeXt6mfHRHZVO40z
	 Zu6jgiAtNzo2mM/OI9lmY+M/tYBuc9FGRtPGHMwkh1VENxv43eFiKBG8cXsx+s9SpN2z1
	 Az9aG9Jltlu03ls04VJNCG3NTODidbg3TvAm8i5xc5C0Cp+3aUOZu/kUyz0nhYhPuYVFg
	 LPjQ5AAoZdB45Fil59t9CoaHHUa+ekyzY0T+sf6Ix1xtm7WTjxq3ilxUn8r9zOc+w5bA2
	 whA8yVzJKUVh+lvLWDHybZxcLP9JqYGgLoSj7LgVURML32zSgbDd9EN0HLLPwIMihXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797125717;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=IFnUiH8ySg7OtBobVy3AkXi/CLG2mFCONj5dnWb/A+Y=;
	b=y5+ytQCJ0FzK7JRcSe6+MZLdXUETYz2oi/tEnaugK4J31meefrJ2EG+PSktBzDzzeb/c
	 voMQMZjzR/+s6b+/gvUXcBOFW78Th4C0w8lA7wioClUin6tA+A30HfIw7PCGsAXM4kZiE
	 2XjcJE/GvXi43daxFU71lNyBFJ5Ng5M3PAy4ezVc3zHxCnbXDRoZ1mpR97RWqD3TEWUSv
	 7FtI7csPI66rrRlDToxi2TIBvOp+PBpUXNLCIetpq2jkt00q3ozGZ5KqPPJR+EOnSQ9NU
	 6zEgu0VGy7m+Z8r7gizW1EFLIN7DE3WfUXzXSTZrLyssMQrMAPT346xhAsUxgOpjnrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OmXBRLzp;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DE14606A325
	for <oe-kbuild-all@lists.linux.dev>; Sun, 13 Dec 2026 01:35:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DE14606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OmXBRLzp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797125717; x=1828661717;
  h=date:from:to:cc:subject:message-id;
  bh=IFnUiH8ySg7OtBobVy3AkXi/CLG2mFCONj5dnWb/A+Y=;
  b=OmXBRLzpuMk6SnYLdDZVnK5Uxkqj48d0mFWwnfwMDn1+ZGIFDcj1fkE1
   Oh9K0GaC5pZesJziFzXNW8/T6LSXK/N+4w2W48ABWVNS59hd/7Jgqomhv
   AP8lFkZoAcL54YhiCIpVksU0QrpU07dISbVab9zF2CtXy1Ih9Rj7e+dvW
   hbww0EWDq6/TpNY7VjUb0ddgZlLGElQHk+irVvJGOizUPpdQyJSMwoggv
   dmTwYMqivWiCvLMZcEO/usA1XWvgb5+YsKxmitiLPIXQGKd/9kVDa9szE
   x0ma87IXyE7/imL+XWosrDqIIms+SOqWnBt7y6qLWwrAmoPe3urwbSRx7
   g==;
X-CSE-ConnectionGUID: /ii7U1TSRx6W5BDBl0gxrg==
X-CSE-MsgGUID: dBxJxPqnQ3Ws7CU5jxIi7w==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6105051"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6105051"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 17:35:15 -0800
X-CSE-ConnectionGUID: P2tdTKS5ROGSB8FcWBM1kQ==
X-CSE-MsgGUID: 6uipto6lQHW7U3t8TgvD8Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="16450099"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 12 Dec 2026 17:35:14 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcYUZ-000000002IJ-3Ez2;
	Sun, 13 Dec 2026 01:35:11 +0000
Date: Sun, 13 Dec 2026 02:34:50 +0100
From: kernel test robot <lkp@intel.com>
To: Frank Wunderlich <frank-w@public-files.de>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [frank-w-bpi-r2-4.14:7.4-rc 184/184]
 drivers/net/pcs/pcs-mtk-lynxi.c:548:13: warning: variable 'flags' set but not
 used
Message-ID: <20261213022644.SONCFa76-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/frank-w/BPI-R2-4.14 7.4-rc
head:   d1d831fda4234a5b69e0dddb7d91bf5371c5ee8b
commit: a1656df519fdf121a7d76e47259553ab301ae423 [184/184] net: pcs: mtk-lynxi: add phya tx rx clock path
config: sparc-randconfig-r2105-20261212 (https://download.01.org/0day-ci/archive/20261213/20261213022644.SONCFa76-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261213/20261213022644.SONCFa76-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261213022644.SONCFa76-lkp@intel.com/

All warnings (new ones prefixed by >>):

   drivers/net/pcs/pcs-mtk-lynxi.c: In function 'mtk_pcs_lynxi_probe':
>> drivers/net/pcs/pcs-mtk-lynxi.c:548:13: warning: variable 'flags' set but not used [-Wunused-but-set-variable=]
     548 |         u32 flags = 0;
         |             ^~~~~


vim +/flags +548 drivers/net/pcs/pcs-mtk-lynxi.c

   538	
   539	#if IS_ENABLED(CONFIG_FWNODE_PCS)
   540	static int mtk_pcs_lynxi_probe(struct platform_device *pdev)
   541	{
   542		struct device *dev = &pdev->dev;
   543		struct fwnode_pcs_provider *pcs_provider;
   544		struct device_node *np = dev->of_node;
   545		struct mtk_pcs_lynxi *mpcs;
   546		struct phylink_pcs *pcs;
   547		struct regmap *regmap;
 > 548		u32 flags = 0;
   549	
   550		mpcs = devm_kzalloc(dev, sizeof(*mpcs), GFP_KERNEL);
   551		if (!mpcs)
   552			return -ENOMEM;
   553	
   554		mpcs->dev = dev;
   555		regmap = syscon_node_to_regmap(np->parent);
   556		if (IS_ERR(regmap))
   557			return PTR_ERR(regmap);
   558	
   559		if (of_property_read_bool(np->parent, "mediatek,phya_trx_ck"))
   560			flags |= MTK_SGMII_FLAG_PHYA_TRX_CK;
   561	
   562		if (of_parse_phandle(np->parent, "resets", 0)) {
   563			mpcs->rstc = of_reset_control_get_shared(np->parent, NULL);
   564			if (IS_ERR(mpcs->rstc))
   565				return PTR_ERR(mpcs->rstc);
   566		} else
   567			mpcs->rstc = NULL;
   568	
   569		reset_control_deassert(mpcs->rstc);
   570		mpcs->sgmii_sel = devm_clk_get_enabled(dev, "sgmii_sel");
   571		if (IS_ERR(mpcs->sgmii_sel))
   572			return PTR_ERR(mpcs->sgmii_sel);
   573	
   574		mpcs->sgmii_rx = devm_clk_get(dev, "sgmii_rx");
   575		if (IS_ERR(mpcs->sgmii_rx))
   576			return PTR_ERR(mpcs->sgmii_rx);
   577	
   578		mpcs->sgmii_tx = devm_clk_get(dev, "sgmii_tx");
   579		if (IS_ERR(mpcs->sgmii_tx))
   580			return PTR_ERR(mpcs->sgmii_tx);
   581	
   582		mpcs->xfi_tphy = devm_of_phy_optional_get(mpcs->dev, np, NULL);
   583		if (IS_ERR(mpcs->xfi_tphy))
   584			return PTR_ERR(mpcs->xfi_tphy);
   585	
   586		pcs = mtk_pcs_lynxi_init(dev, of_fwnode_handle(np), regmap,
   587					 (uintptr_t)of_device_get_match_data(dev),
   588					 mpcs);
   589		if (IS_ERR(pcs))
   590			return PTR_ERR(pcs);
   591	
   592		regmap_set_bits(mpcs->regmap, SGMSYS_QPHY_PWR_STATE_CTRL, SGMII_PHYA_PWD);
   593	
   594		platform_set_drvdata(pdev, mpcs);
   595	
   596		pcs_provider = devm_fwnode_pcs_add_provider(dev, dev_fwnode(dev),
   597							    fwnode_pcs_simple_xlate, &mpcs->pcs);
   598		if (IS_ERR(pcs_provider))
   599			return PTR_ERR(pcs_provider);
   600	
   601		return 0;
   602	}
   603	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
