Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407560;
	b=B/jo7x7VfGDP9sxzskESfZCzwgUECBNTT0L5zY/NFDS0xbKVU9Wyhb7q3zuAeo2Dpz9j
	 kP4DfeVcYOHABgZ4lMqhTa2HMw2ghfDgqG4DkTfOkvteXu8qli9EhTqepMdLe/OrLa2Ko
	 AkowVljMJIBiWD2rlZnahKXrlUkdQAVyf/6lhLnM/PXz+kQL8qI6y6qGFrnedQ+R74Oda
	 3Ga+tKn1Nw9tZy9Kf7Z3ZR7sZd/K2LvnerUBSM+ecrzfNnVyVyqSDpaBfkJ93hQj+rGdG
	 aoj2SNNUxfHInPQ+/eMUOKejis83MIcn2zSiGJTG8i2m+khNobMeuZXJCtkqnqe5y9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407560;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=lx5ElE3ndRqF7RomMdmS67pUzBjT2QU3h8eLoBXVaeo=;
	b=FGiEfrbzGDgaQsuJbYzHdTZnqrF1YL9KbZSzKX+/6pITFRa6fZlRmUDnZAAdsAR4mzZV
	 MihwLZy9tmOv/RpKkLM2G0jad0o+qzM9XSiah/s82mcDT9X38umn5MfzgWDqImHX1HXqn
	 +0G9OONVtquPrGWIBtFPYbQLM/z6F/LSDI4LRQq/RXHCadvyGcQ+p+ip9bM1VejUOk3sz
	 MKNPLNj3ujiH1DZ5Fq36CWwaflvUOslyFXNRzdB8WhNylY17lawnYoPPuADXn720lPv9e
	 UhGA534tOP40lxN/99SwihVr6a2XYf31utSramDhI3UsIJdCj9DqWMCJ4yQL29WR6zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QJYWZnYS;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AAF6606A329
	for <oe-kbuild-all@lists.linux.dev>; Wed, 16 Dec 2026 07:52:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AAF6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QJYWZnYS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797407559; x=1828943559;
  h=date:from:to:cc:subject:message-id;
  bh=lx5ElE3ndRqF7RomMdmS67pUzBjT2QU3h8eLoBXVaeo=;
  b=QJYWZnYS6/B4rG6/wDFSR9HpoEyjJwUJv6xmdlELswyWDZ12bzv3g0KD
   1scLs3fwAfAf9gaq3keWVkXGENFnJUYRca3QJ0HtYY/08keLL8TM/ielb
   H+yJR5v7H8Ur18znPyS+sbUlFr3C7tY8dPKNb0A5GWNAuzJ/zzqSBimMf
   PlPMa/mt6TYvcVDAeng2P8EYNy3qxaXLLA3+lD/+1v8YK4ob6hOgfceI1
   1neW6GMA7nlDIwcbGj/ETfFVL9IuePyU3Cv9nQiRHO4hVGm2sDvbZCfqN
   HLcFXhUj2peF7I7RkKCL8nubYnx+ZHWE6p1os19ImV1cJflH9FlF7mLc/
   w==;
X-CSE-ConnectionGUID: E2y4/Oz2S5yAzH30gb0wjg==
X-CSE-MsgGUID: Mxl2HWheQJ6rxbNlbkUAAA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6347673"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6347673"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 23:52:39 -0800
X-CSE-ConnectionGUID: oVHVpsYnQ7mhPHP2HPczPA==
X-CSE-MsgGUID: mryoS8QURweApmBV3InQ4Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17507126"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 15 Dec 2026 23:52:38 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdjoR-000000003bx-1oxL;
	Wed, 16 Dec 2026 07:52:35 +0000
Date: Wed, 16 Dec 2026 08:52:06 +0100
From: kernel test robot <lkp@intel.com>
To: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [morimoto:sound-cleanup-2026-12-16-2 28/288]
 sound/soc/soc-ops-test.c:609:43: error: 'priv->component' is a pointer; did
 you mean to use '->'?
Message-ID: <20261216084950.wiIq1KUw-lkp@intel.com>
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
config: i386-randconfig-2200-20261216 (https://download.01.org/0day-ci/archive/20261216/20261216084950.wiIq1KUw-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216084950.wiIq1KUw-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216084950.wiIq1KUw-lkp@intel.com/

All errors (new ones prefixed by >>):

   sound/soc/soc-ops-test.c: In function 'soc_ops_test_limit_card':
>> sound/soc/soc-ops-test.c:609:43: error: 'priv->component' is a pointer; did you mean to use '->'?
     609 |         ret = regmap_write(priv->component.regmap, 0x0, 0x0);
         |                                           ^
         |                                           ->
   sound/soc/soc-ops-test.c: In function 'soc_ops_test_limit_volume':
   sound/soc/soc-ops-test.c:658:42: error: 'priv->component' is a pointer; did you mean to use '->'?
     658 |         ret = regmap_read(priv->component.regmap, 0x0, &val);
         |                                          ^
         |                                          ->
   sound/soc/soc-ops-test.c: In function 'soc_ops_test_limit_volume_sx':
   sound/soc/soc-ops-test.c:697:42: error: 'priv->component' is a pointer; did you mean to use '->'?
     697 |         ret = regmap_read(priv->component.regmap, 0x0, &val);
         |                                          ^
         |                                          ->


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
