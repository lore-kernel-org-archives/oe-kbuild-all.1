Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413143;
	b=WhAumebJYsFTtjhZvRMY8mFculVAxnGJ5xH4RqqpgUd7SpQjWVrqGnPN3iazKKSoRAQi
	 TxDIlND49QxhqQJwZ2qxWVQLVOivfCiKNkmvr3uBYLM/Hbow/hpDi5B66qMT6FUbH2QP2
	 igidrQWlANSAKXrt4SKBCcCVAlYl0O6d9Rio6EanUsXC8hjR/8AIIcZZnpzQeTC7RSvb+
	 vDb1isOh4BqNKGysK/nLGOFbiT85rC+AFM+A6V5Zl6H/ojyCiMRB5zUQ4VEOIMiABpzfv
	 flTj71nmAzBIdI0X/gBTMtZftuRieREWfTfmV+ACl44Qy7AxvCCjm3bQx34JiV4DWLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413143;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=4cmZkRY3ULqFKDRyQ7iFBefxH/FPc89nEuUv74rfU9c=;
	b=AYAFDQZxXgS8pg58ppmWvL+HNQmq/qOjJLN8+Ln+UUklORNClZ5Cgq2xLx9ED3v8odll
	 u3gOEqBLCOX23BCekwNsQbanhvWwGvUx9codmCfXXUqcRZanNPnpP4UjiQPz7yi3GdN8E
	 Vhz3lsCHOKOivQ5u5yIXUeN7dt9TT3NNpKUGMCscYzSn/ueopPdwAuRiardC2ZzPw0oAW
	 pyZ3QFzisFIvOP7LwDmYmb1HTzRwLMghHGfYJEHkayOkqUhYpviB0E4qzZTTqZGtxEPSo
	 TVrLidGTnRkN/7ThVKXxQ7e7OXYNlZHTlV8kGUQx9nHOj70J0eA884IemzIIAM58G+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OmkmICmu;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97F38606A31F
	for <oe-kbuild-all@lists.linux.dev>; Wed, 16 Dec 2026 09:25:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97F38606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OmkmICmu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797413143; x=1828949143;
  h=date:from:to:cc:subject:message-id;
  bh=4cmZkRY3ULqFKDRyQ7iFBefxH/FPc89nEuUv74rfU9c=;
  b=OmkmICmuxdrEilQGOMDy9gm2dEQkWVCm/XPmH7o1pRBaYR6hvkfPERTI
   wDhYnZukyXj3T1ZKHbR2U7IdffoZzZcHSjMRVATiCpZELrT1Ty/eRqSR2
   nN1+QeXUQ7dq0K8kVXv5wR9atQ0jpPC/2+sI5ctZCx4z/tUmRelp+T1eP
   LzSqTn0ub04aTL7rpyVF4t4oTgnDgSPdLYMXVskyUSua3F6kQuTZf/Z/r
   BsxvyN2fLZy0/Co5VG9Vz1bIVL+k/S9s4kGXu/W4zIdgGemLSTzXl5EPG
   Rxb3QwvCL7ytps4X3E7PLR0BFtdTaGhxjIV1NcLYWRnL1barHeNrawmky
   Q==;
X-CSE-ConnectionGUID: hfNPViYJTrKXi0X3+QPpPg==
X-CSE-MsgGUID: 8YB/fSVES8q/clIQe7cBLg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6565172"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6565172"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 01:25:43 -0800
X-CSE-ConnectionGUID: cEqYF234SVm8sZ0pT6A0yA==
X-CSE-MsgGUID: f9g77jAgS1aYeefdnBi1JA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17963324"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 16 Dec 2026 01:25:40 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdlGU-000000003dx-3KlM;
	Wed, 16 Dec 2026 09:25:38 +0000
Date: Wed, 16 Dec 2026 10:25:37 +0100
From: kernel test robot <lkp@intel.com>
To: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [morimoto:sound-cleanup-2026-12-16-2 177/288]
 sound/soc/soc-ops-test.c:596:36: error: dereferencing pointer to incomplete
 type 'struct snd_soc_card'
Message-ID: <20261216101535.125SUlwV-lkp@intel.com>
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
commit: f250a538c3aa9894d17b54ffab61f22c2b79f08c [177/288] ASoC: move struct snd_soc_card/snd_soc_card_driver to soc-card.[hc]
config: nios2-randconfig-2003-20261216 (https://download.01.org/0day-ci/archive/20261216/20261216101535.125SUlwV-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216101535.125SUlwV-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216101535.125SUlwV-lkp@intel.com/

All errors (new ones prefixed by >>):

   sound/soc/soc-ops-test.c: In function 'soc_ops_test_limit_card':
>> sound/soc/soc-ops-test.c:596:36: error: dereferencing pointer to incomplete type 'struct snd_soc_card'
     card = kunit_kzalloc(test, sizeof(*card), GFP_KERNEL);
                                       ^~~~~
   sound/soc/soc-ops-test.c:609:36: error: 'priv->component' is a pointer; did you mean to use '->'?
     ret = regmap_write(priv->component.regmap, 0x0, 0x0);
                                       ^
                                       ->
   sound/soc/soc-ops-test.c: In function 'soc_ops_test_limit_volume':
   sound/soc/soc-ops-test.c:658:35: error: 'priv->component' is a pointer; did you mean to use '->'?
     ret = regmap_read(priv->component.regmap, 0x0, &val);
                                      ^
                                      ->
   sound/soc/soc-ops-test.c: In function 'soc_ops_test_limit_volume_sx':
   sound/soc/soc-ops-test.c:697:35: error: 'priv->component' is a pointer; did you mean to use '->'?
     ret = regmap_read(priv->component.regmap, 0x0, &val);
                                      ^
                                      ->


vim +596 sound/soc/soc-ops-test.c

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
27702ec9baefa0 HyeongJun An 2026-12-13 @596  	card = kunit_kzalloc(test, sizeof(*card), GFP_KERNEL);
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
27702ec9baefa0 HyeongJun An 2026-12-13  609  	ret = regmap_write(priv->component.regmap, 0x0, 0x0);
27702ec9baefa0 HyeongJun An 2026-12-13  610  	KUNIT_ASSERT_FALSE(test, ret);
27702ec9baefa0 HyeongJun An 2026-12-13  611  
27702ec9baefa0 HyeongJun An 2026-12-13  612  	return card;
27702ec9baefa0 HyeongJun An 2026-12-13  613  }
27702ec9baefa0 HyeongJun An 2026-12-13  614  

:::::: The code at line 596 was first introduced by commit
:::::: 27702ec9baefa04c222990d222aa77a410a4e79c ASoC: ops-test: Test snd_soc_limit_volume()

:::::: TO: HyeongJun An <sammiee5311@gmail.com>
:::::: CC: Mark Brown <broonie@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
