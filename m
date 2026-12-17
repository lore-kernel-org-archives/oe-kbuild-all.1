Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498055;
	b=GCznejP5zGELZHBfk7BlygOe4R//6UhlHPgnVREszqbIjCntwCTScvPscp1ezoKoxa3N
	 kf3iAqYZ89fXfRQLfB9OhC/1Hk6N3/BVUU0/lOtD+XcHIeC3lY5q/GnZ2dSxRkLTISGoB
	 LOK0yjEErcYKPNTIrdWY6JQ0v+TBP+C1TDp2f134wPvBWe3qQKfgifRAjar/J/OQg4E3J
	 MEV15FrY9TE6UlxLLH2aHvg7rp3h0TTVAAtptWAut3fRYnB6ItZtKElKbSTVYiWebSNmb
	 BL5k0Zl44Wrpa+1GFZ/9QFbcMvMygFuIrCZeoEKeakToegAgsdQg2VNgN/nUn1vRIug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498055;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=tqHW9FHO5emPibd8KC/7MzCPcdCtrCXSH4JdJf0K4Jo=;
	b=XZWPxgmSLh+6OHIsCrT6wwqsUBqulppY7oQFcMTvQzOzUPnxUTq4CSLO+Sm6ipIUZJIl
	 eMhWDdy5UmT9uNSzRd15BEh6Ra4k1Ztt+FkE6AR403/OjGxKt1Bcja/FOeR0w5+totQiM
	 2tmRiAH9tyk4VQhjTnDFR07TMhjUFI1KrmKduvVWqaJtMzuK2jlKYdkIyoeXpGhXLQ5r5
	 OnzrV6JygxtYWgEQOVIqbznU8CpxCBFyViqTGUc0+/3mk3DHYdoZzQhyI7i+rkbZE/vyx
	 wst0Et3RMjhWzNcXVo4rTx7xYxw5DsnYYqy+m4ZK0Nj/l9/bWaoNom0UHf0svVseaTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TyuaXcgy;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1762C606A329
	for <oe-kbuild-all@lists.linux.dev>; Thu, 17 Dec 2026 09:00:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1762C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TyuaXcgy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797498055; x=1829034055;
  h=date:from:to:cc:subject:message-id;
  bh=tqHW9FHO5emPibd8KC/7MzCPcdCtrCXSH4JdJf0K4Jo=;
  b=TyuaXcgyyu+s2ox0r29bielfwcJzRjO7sv5y2+Gz7uNQtAK5oORuwrb/
   cltvAGfI7DjuhnoWhPG6L2WhBwy9v8oJSdDGlL+AXQCuwb28I8cxuBSjF
   qM9BnLPo81QgTgjnFumnttcAgTMIGkTW8mH28zsvNHoVcTUQSmNTokHWN
   2pgmYi2SdLIsqbOK3Yzj1ve8u2IRqfxV0eSr7jrUfbLP0bm+O2wa0XFLZ
   YV604nVTDziZ4gXG/itvksUr5kfOa+SNRQodczaKSgmGMGNgGLSAD+ajl
   SCRSnLXTxOFy3mBP+xfFNwsGSdVc5MHHD27XNd3zRD+0FW6z1b0exwTje
   g==;
X-CSE-ConnectionGUID: axj+6umZSJOJWYXV/94SBg==
X-CSE-MsgGUID: n+w9pCOLRdWvfc1ybIFTNw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6534541"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6534541"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 01:00:53 -0800
X-CSE-ConnectionGUID: SJKnxGVXQ66hXjGHGdv5qw==
X-CSE-MsgGUID: WLgfbjaKTNy2VUW5y/7hPw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18136860"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 17 Dec 2026 01:00:52 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xe7M1-0000000046v-2HCO;
	Thu, 17 Dec 2026 09:00:49 +0000
Date: Thu, 17 Dec 2026 10:00:02 +0100
From: kernel test robot <lkp@intel.com>
To: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Cc: oe-kbuild-all@lists.linux.dev
Subject: [morimoto:sound-cleanup-2026-12-17 261/288]
 sound/soc/soc-card.c:1806:2: warning: variable 'ret' is used uninitialized
 whenever 'for' loop exits because its condition is false
Message-ID: <20261217095304.AF4Gm4sq-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild-all@lists.linux.dev
List-Id: <oe-kbuild-all.lists.linux.dev>
List-Post: <mailto:oe-kbuild-all@lists.linux.dev>
List-Help: <mailto:oe-kbuild-all+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild-all+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild-all+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild-all+owner@lists.linux.dev>
Precedence: list

tree:   https://github.com/morimoto/linux sound-cleanup-2026-12-17
head:   9c012dd010819f56e4e49c813d31251da47ac241
commit: c8c2e5fd8a826c6168773b000a9a65e91b2509ff [261/288] ASoC: soc-card: use missing soc_card_ret()
config: arm-randconfig-r2105-20261217 (https://download.01.org/0day-ci/archive/20261217/20261217095304.AF4Gm4sq-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 038a67bd2ec183fbab25d528267965ae7f74ce5c)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261217/20261217095304.AF4Gm4sq-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261217095304.AF4Gm4sq-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> sound/soc/soc-card.c:1806:2: warning: variable 'ret' is used uninitialized whenever 'for' loop exits because its condition is false [-Wsometimes-uninitialized]
    1806 |         for_each_card_driver_pre_auxs(card_driver, i, aux) {
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/sound/soc-card.h:204:7: note: expanded from macro 'for_each_card_driver_pre_auxs'
     204 |              ((i) < (card_driver)->num_aux_devs) && ((aux) = &(card_driver)->aux_dev[i]); \
         |              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   sound/soc/soc-card.c:1811:26: note: uninitialized use occurs here
    1811 |         return snd_soc_ret(dev, ret, "\n");
         |                                 ^~~
   sound/soc/soc-card.c:1806:2: note: remove the condition if it is always true
    1806 |         for_each_card_driver_pre_auxs(card_driver, i, aux) {
         |         ^
   include/sound/soc-card.h:204:7: note: expanded from macro 'for_each_card_driver_pre_auxs'
     204 |              ((i) < (card_driver)->num_aux_devs) && ((aux) = &(card_driver)->aux_dev[i]); \
         |              ^
>> sound/soc/soc-card.c:1806:2: warning: variable 'ret' is used uninitialized whenever '&&' condition is false [-Wsometimes-uninitialized]
    1806 |         for_each_card_driver_pre_auxs(card_driver, i, aux) {
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/sound/soc-card.h:204:7: note: expanded from macro 'for_each_card_driver_pre_auxs'
     204 |              ((i) < (card_driver)->num_aux_devs) && ((aux) = &(card_driver)->aux_dev[i]); \
         |              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   sound/soc/soc-card.c:1811:26: note: uninitialized use occurs here
    1811 |         return snd_soc_ret(dev, ret, "\n");
         |                                 ^~~
   sound/soc/soc-card.c:1806:2: note: remove the '&&' if its condition is always true
    1806 |         for_each_card_driver_pre_auxs(card_driver, i, aux) {
         |         ^
   include/sound/soc-card.h:204:7: note: expanded from macro 'for_each_card_driver_pre_auxs'
     204 |              ((i) < (card_driver)->num_aux_devs) && ((aux) = &(card_driver)->aux_dev[i]); \
         |              ^
   sound/soc/soc-card.c:1780:17: note: initialize the variable 'ret' to silence this warning
    1780 |         int num, i, ret;
         |                        ^
         |                         = 0
   2 warnings generated.


vim +1806 sound/soc/soc-card.c

1679671ec74dee Kuninori Morimoto 2026-05-27  1773  
8a250b8be1fe17 Kuninori Morimoto 2026-05-27  1774  int snd_soc_card_driver_of_parse_aux_devs(struct device *dev,
8a250b8be1fe17 Kuninori Morimoto 2026-05-27  1775  					  struct snd_soc_card_driver *card_driver,
8a250b8be1fe17 Kuninori Morimoto 2026-05-27  1776  					  const char *propname)
8a250b8be1fe17 Kuninori Morimoto 2026-05-27  1777  {
8a250b8be1fe17 Kuninori Morimoto 2026-05-27  1778  	struct device_node *node = dev->of_node;
8a250b8be1fe17 Kuninori Morimoto 2026-05-27  1779  	struct snd_soc_aux_dev *aux;
c8c2e5fd8a826c Kuninori Morimoto 2026-12-17  1780  	int num, i, ret;
8a250b8be1fe17 Kuninori Morimoto 2026-05-27  1781  
8a250b8be1fe17 Kuninori Morimoto 2026-05-27  1782  	num = of_count_phandle_with_args(node, propname, NULL);
c8c2e5fd8a826c Kuninori Morimoto 2026-12-17  1783  	if (num == -ENOENT)
8a250b8be1fe17 Kuninori Morimoto 2026-05-27  1784  		return 0;
c8c2e5fd8a826c Kuninori Morimoto 2026-12-17  1785  	else if (num < 0)
c8c2e5fd8a826c Kuninori Morimoto 2026-12-17  1786  		return snd_soc_ret(dev, num, "Property '%s' could not be read\n", propname);
8a250b8be1fe17 Kuninori Morimoto 2026-05-27  1787  
8a250b8be1fe17 Kuninori Morimoto 2026-05-27  1788  	aux = devm_kzalloc_objs(dev, *aux, num);
c8c2e5fd8a826c Kuninori Morimoto 2026-12-17  1789  	if (!aux) {
c8c2e5fd8a826c Kuninori Morimoto 2026-12-17  1790  		ret = -ENOMEM;
c8c2e5fd8a826c Kuninori Morimoto 2026-12-17  1791  		goto err;
c8c2e5fd8a826c Kuninori Morimoto 2026-12-17  1792  	}
8a250b8be1fe17 Kuninori Morimoto 2026-05-27  1793  
8a250b8be1fe17 Kuninori Morimoto 2026-05-27  1794  	card_driver->aux_dev		= aux;
8a250b8be1fe17 Kuninori Morimoto 2026-05-27  1795  	card_driver->num_aux_devs	= num;
8a250b8be1fe17 Kuninori Morimoto 2026-05-27  1796  
8a250b8be1fe17 Kuninori Morimoto 2026-05-27  1797  	for_each_card_driver_pre_auxs(card_driver, i, aux) {
8a250b8be1fe17 Kuninori Morimoto 2026-05-27  1798  		aux->dlc.of_node = of_parse_phandle(node, propname, i);
8a250b8be1fe17 Kuninori Morimoto 2026-05-27  1799  		if (!aux->dlc.of_node)
8a250b8be1fe17 Kuninori Morimoto 2026-05-27  1800  			goto roll_back;
8a250b8be1fe17 Kuninori Morimoto 2026-05-27  1801  	}
8a250b8be1fe17 Kuninori Morimoto 2026-05-27  1802  
8a250b8be1fe17 Kuninori Morimoto 2026-05-27  1803  	return 0;
8a250b8be1fe17 Kuninori Morimoto 2026-05-27  1804  
8a250b8be1fe17 Kuninori Morimoto 2026-05-27  1805  roll_back:
8a250b8be1fe17 Kuninori Morimoto 2026-05-27 @1806  	for_each_card_driver_pre_auxs(card_driver, i, aux) {
8a250b8be1fe17 Kuninori Morimoto 2026-05-27  1807  		if (aux->dlc.of_node)
8a250b8be1fe17 Kuninori Morimoto 2026-05-27  1808  			of_node_put(aux->dlc.of_node);
8a250b8be1fe17 Kuninori Morimoto 2026-05-27  1809  	}
c8c2e5fd8a826c Kuninori Morimoto 2026-12-17  1810  err:
c8c2e5fd8a826c Kuninori Morimoto 2026-12-17  1811  	return snd_soc_ret(dev, ret, "\n");
8a250b8be1fe17 Kuninori Morimoto 2026-05-27  1812  }
8a250b8be1fe17 Kuninori Morimoto 2026-05-27  1813  EXPORT_SYMBOL_GPL(snd_soc_card_driver_of_parse_aux_devs);
8a250b8be1fe17 Kuninori Morimoto 2026-05-27  1814  

:::::: The code at line 1806 was first introduced by commit
:::::: 8a250b8be1fe17613f954b90c76c76408780954b ASoC: soc-card: add snd_soc_card_driver_of_parse_aux_devs()

:::::: TO: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
:::::: CC: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
