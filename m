Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411885;
	b=zWngSeTiANjklVx3m04560yCMM1RPNo62OXERbu1Qar65m+2FgA4Ffl7ECgH2tLbvo+U
	 w9yiomPoZtWIaPftrr3itDWkPaJnPQ4kha/C/SQ293x9W80qqIEO26fOqYUlAYlZjHI/G
	 LZdjxnnpxmDI38aB0LGWF2dPTFE9tOZRXhImKbYbpqUtRrX2R9NtL42OJvGXmcI11H7i6
	 plw15xX4jVgrtv0wHnslbR97irvil4PVASiJR3FAGogMCrB0pP5vDZNXMvRePrm1tU/R7
	 kEkdRVaZFU9CIWAWffrCW3got+Dh1TlisOagWdRK1BacVs4rV2/ey/3K7kzD1bCdJpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411885;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=7s6ZHDijjkeAmuLSmNHjoMFX6oHe8pVhXAnXbAbAQI4=;
	b=wD0pHSTAjB1BXjQnVW0zD8Qc585y5tpztB0AqHw57DLYZJBaJDCqtXRk73hzSp5USmQi
	 vKCuFzl1ThhHktIZhlEO+KVlw1Y50zMsN9PpTOJ9vuC+QpgKQKSWZe87E/dyYepmYpAdd
	 Wx1wZHkYGYXc7dkCUPhCRRO94Gx4RQYECAhuGCs2HDPM4S69oGM1jnalkPUOQY6SXzM/r
	 I51OtT/TwxRjB9LuSiJmnEzIH7WSqpcD0CK/iw8IEE3UKTax4zEXvi7oN8U1VttTSlnJX
	 q2v4ZyW532OGLSiNva8SknfriWQUBBrs+pqrD9MY6Iwihn5MYjZQrp1baSGytIdODnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a+pZjsyC;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29B98606A320
	for <oe-kbuild-all@lists.linux.dev>; Wed, 16 Dec 2026 09:04:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29B98606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a+pZjsyC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797411885; x=1828947885;
  h=date:from:to:cc:subject:message-id;
  bh=7s6ZHDijjkeAmuLSmNHjoMFX6oHe8pVhXAnXbAbAQI4=;
  b=a+pZjsyCC3iBqus/xknaRUlnaYh2zowfIbmMSdaqTI/mtoxIXc2A+4Qu
   a2wqqcEWdYJ1g0SdLzF/qY0PRNINYUyVHJiKArrq+3Z4yys++ZVtA0QJh
   G6VTtn2SIDm4tA6JfSJpmIcKwsqd/ibLS8AvIL3LWPqIEr+g6u/FXqUnP
   byhcRZajGRKPaePmnx0KDyaU2mFVhihhiqsr4TXAhiCGo1lvE9+gawvip
   jDWvSQFqCswWwP3ZJLt1WOnTZLSGbTWjkE92QScUF3klznhTtkXg6TeAn
   Af4c7yPtWOm7w564hbKNqr03clVAuvx5Elq1FGIAFmj8vTce3EmGIZ7Hh
   g==;
X-CSE-ConnectionGUID: 53pLZKM5ROyP8hKh+sFRtg==
X-CSE-MsgGUID: J4HadJ50Qt2NPbGy49iKsQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6370175"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6370175"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 01:04:42 -0800
X-CSE-ConnectionGUID: HUKFkxZ4RwiJcyzmaBG9Dg==
X-CSE-MsgGUID: E8smEXAAQq6NXyieJ0BjYw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="18918764"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 16 Dec 2026 01:04:40 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdkwA-000000003dV-1S5L;
	Wed, 16 Dec 2026 09:04:38 +0000
Date: Wed, 16 Dec 2026 10:04:33 +0100
From: kernel test robot <lkp@intel.com>
To: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [morimoto:sound-cleanup-2026-12-16-2 28/288]
 sound/soc/soc-ops-test.c:609:36: error: member reference type 'struct
 snd_soc_component *' is a pointer; did you mean to use '->'?
Message-ID: <20261216095544.uXLGNeeP-lkp@intel.com>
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
commit: 2fb77d67ec90c76c6b718f790ce79de2729ce7dc [28/288] ASoC: add test-hack method
config: x86_64-randconfig-2200-20261216 (https://download.01.org/0day-ci/archive/20261216/20261216095544.uXLGNeeP-lkp@intel.com/config)
compiler: clang version 23.1.7 (https://github.com/llvm/llvm-project 6532c21545b74e8dbc62183785d397da73e2442e)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216095544.uXLGNeeP-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216095544.uXLGNeeP-lkp@intel.com/

All errors (new ones prefixed by >>):

>> sound/soc/soc-ops-test.c:609:36: error: member reference type 'struct snd_soc_component *' is a pointer; did you mean to use '->'?
     609 |         ret = regmap_write(priv->component.regmap, 0x0, 0x0);
         |                            ~~~~~~~~~~~~~~~^
         |                                           ->
   sound/soc/soc-ops-test.c:658:35: error: member reference type 'struct snd_soc_component *' is a pointer; did you mean to use '->'?
     658 |         ret = regmap_read(priv->component.regmap, 0x0, &val);
         |                           ~~~~~~~~~~~~~~~^
         |                                          ->
   sound/soc/soc-ops-test.c:697:35: error: member reference type 'struct snd_soc_component *' is a pointer; did you mean to use '->'?
     697 |         ret = regmap_read(priv->component.regmap, 0x0, &val);
         |                           ~~~~~~~~~~~~~~~^
         |                                          ->
   3 errors generated.


vim +609 sound/soc/soc-ops-test.c

b00ec42dff9952 HyeongJun An 2026-10-19  578  
27702ec9baefa0 HyeongJun An 2026-12-13  579  KUNIT_DEFINE_ACTION_WRAPPER(soc_ops_test_card_free, snd_card_free,
27702ec9baefa0 HyeongJun An 2026-12-13  580  			    struct snd_card *);
27702ec9baefa0 HyeongJun An 2026-12-13  581  
27702ec9baefa0 HyeongJun An 2026-12-13  582  /*
27702ec9baefa0 HyeongJun An 2026-12-13  583   * Add the control to a card that is never registered, so userspace
27702ec9baefa0 HyeongJun An 2026-12-13  584   * cannot reach it, and clear its register
27702ec9baefa0 HyeongJun An 2026-12-13  585   */
27702ec9baefa0 HyeongJun An 2026-12-13  586  static struct snd_soc_card *soc_ops_test_limit_card(struct kunit *test,
27702ec9baefa0 HyeongJun An 2026-12-13  587  						    const struct snd_kcontrol_new *template)
27702ec9baefa0 HyeongJun An 2026-12-13  588  {
27702ec9baefa0 HyeongJun An 2026-12-13  589  	struct soc_ops_test_priv *priv = test->priv;
27702ec9baefa0 HyeongJun An 2026-12-13  590  	struct snd_soc_card *card;
27702ec9baefa0 HyeongJun An 2026-12-13  591  	struct device *dev;
27702ec9baefa0 HyeongJun An 2026-12-13  592  	int ret;
27702ec9baefa0 HyeongJun An 2026-12-13  593  
27702ec9baefa0 HyeongJun An 2026-12-13  594  	dev = kunit_device_register(test, "soc_ops_test_card");
27702ec9baefa0 HyeongJun An 2026-12-13  595  	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, dev);
27702ec9baefa0 HyeongJun An 2026-12-13  596  	card = kunit_kzalloc(test, sizeof(*card), GFP_KERNEL);
27702ec9baefa0 HyeongJun An 2026-12-13  597  	KUNIT_ASSERT_NOT_NULL(test, card);
27702ec9baefa0 HyeongJun An 2026-12-13  598  	card->dev = dev;
27702ec9baefa0 HyeongJun An 2026-12-13  599  
27702ec9baefa0 HyeongJun An 2026-12-13  600  	ret = snd_card_new(dev, -1, NULL, THIS_MODULE, 0, &card->snd_card);
27702ec9baefa0 HyeongJun An 2026-12-13  601  	KUNIT_ASSERT_EQ(test, ret, 0);
27702ec9baefa0 HyeongJun An 2026-12-13  602  	ret = kunit_add_action_or_reset(test, soc_ops_test_card_free, card->snd_card);
27702ec9baefa0 HyeongJun An 2026-12-13  603  	KUNIT_ASSERT_EQ(test, ret, 0);
27702ec9baefa0 HyeongJun An 2026-12-13  604  
27702ec9baefa0 HyeongJun An 2026-12-13  605  	ret = snd_ctl_add(card->snd_card,
27702ec9baefa0 HyeongJun An 2026-12-13  606  			  snd_soc_cnew(template, &priv->component, NULL, NULL));
27702ec9baefa0 HyeongJun An 2026-12-13  607  	KUNIT_ASSERT_EQ(test, ret, 0);
27702ec9baefa0 HyeongJun An 2026-12-13  608  
27702ec9baefa0 HyeongJun An 2026-12-13 @609  	ret = regmap_write(priv->component.regmap, 0x0, 0x0);
27702ec9baefa0 HyeongJun An 2026-12-13  610  	KUNIT_ASSERT_FALSE(test, ret);
27702ec9baefa0 HyeongJun An 2026-12-13  611  
27702ec9baefa0 HyeongJun An 2026-12-13  612  	return card;
27702ec9baefa0 HyeongJun An 2026-12-13  613  }
27702ec9baefa0 HyeongJun An 2026-12-13  614  

:::::: The code at line 609 was first introduced by commit
:::::: 27702ec9baefa04c222990d222aa77a410a4e79c ASoC: ops-test: Test snd_soc_limit_volume()

:::::: TO: HyeongJun An <sammiee5311@gmail.com>
:::::: CC: Mark Brown <broonie@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
